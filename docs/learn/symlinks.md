# Symlinks

## The problem

Say you keep everything important under `~/repos`, because that's the one
folder you back up.

But your computer saves other files you might want, sometimes without you
noticing. Your shell settings, for example, get written to `~/.zshrc`. That's
outside `~/repos`, so it isn't backed up: if the computer died, your PATH setup
would go with it.

You *could* copy `.zshrc` into `~/repos` every time you change it, but you'll
forget, and the backup goes stale. If you instead *moved* `.zshrc` into
`~/repos`, it would get backed up, but Zsh couldn't find it: Zsh only ever
looks at `~/.zshrc`.

What you want is one file that lives in `~/repos` but also answers to the name
`~/.zshrc`.

## The symlink

That's what a **symlink** (symbolic link) is: a tiny file whose whole contents
are a path to another file or folder. The filesystem marks it as a special
type, "link".

When a program opens it, the kernel sees that type, reads the path inside and
opens that file instead. Zsh asks for `~/.zshrc` and gets the text of the file
in `~/repos`. Zsh never knows there was a link.

## Example 1: .zshrc

Put your `.zshrc` somewhere it gets backed up, a place you know to look:

```zsh
mkdir -p ~/repos/dotfiles

# if you already have a .zshrc file
mv ~/.zshrc ~/repos/dotfiles/zshrc

# if you don't have one, this is what one looks like
cat > ~/repos/dotfiles/zshrc << 'EOF'
export PATH="$HOME/.local/bin:$PATH"   # also look in ~/.local/bin for commands (where claude lives)
alias gs="git status"                  # type gs, get git status
cd ~/repos                             # every new terminal starts in your repos folder
EOF
```

Now put a link where Zsh already looks, and see what you made:

```zsh
ln -s ~/repos/dotfiles/zshrc ~/.zshrc   # ln -s TARGET LINKNAME: same order as cp
cd ~ && ls -l .zshrc
```

```text
lrwxr-xr-x  1 user001  staff  37 Dec  2 14:40 .zshrc -> /Users/user001/repos/dotfiles/zshrc
```

The `l` at the front of `lrwxr-xr-x` says it's a link, and the arrow shows the
path stored inside it. (The shell turns `~` into `/Users/user001` before `ln`
sees it.) Open either name in your editor and you're editing the same file.

## Breaking it

Nothing updates a link when its target moves. Rename `~/repos/dotfiles` to
`~/repos/config`, and `~/.zshrc` still points to `~/repos/dotfiles/zshrc`,
which no longer exists. Zsh finds nothing to read and starts with its
defaults, without your PATH and other settings.

That's a **dangling link**. Rename the folder back, or remake the link with
the new path:

```zsh
ln -sf ~/repos/config/zshrc ~/.zshrc    # -f (--force): replace whatever is at LINKNAME
```

## Undoing it

```zsh
rm ~/.zshrc                             # remove the link; the file it points to is untouched
mv ~/repos/dotfiles/zshrc ~/.zshrc      # move the real file back
```

## Example 2: .venv

In any project where uv made a `.venv`:

```zsh
ls -l .venv/bin/python
```

```text
lrwxr-xr-x@ 1 user001  staff  86 Dec  1 15:32 .venv/bin/python -> /Users/user001/.local/share/uv/python/cpython-3.14-macos-aarch64-none/bin/python3.14
```

The `.venv` folder in your repo holds a link to the Python interpreter that uv
installed once, somewhere else, so every project can share it. (The `@` after
the permissions means the file has macOS extended attributes; it isn't about
the link.)

## In quikstart

`template/` is what copier copies into a new project. Files that should be the
same in the kit and in every project live once, in the kit, and `template/`
links to them:

```zsh
ls -l template/docs
```

```text
learn -> ../../docs/learn
process -> ../../docs/process
templates -> ../../docs/templates
```

- **Relative links.** `../../docs/learn` is resolved from the folder the link
  sits in, so it works wherever the repo is cloned. An absolute link like
  `/Users/you/repos/quikstart/docs/learn` would dangle on every other machine.
  To make one, `cd` into the folder that will hold the link, then run
  `ln -s ../.editorconfig .editorconfig`.
- **git** stores the link itself (the path inside it, with file mode
  `120000`), not a copy of the file. `git status` shows `T` (type change) when
  a file becomes a link.
- **copier** follows links (`_preserve_symlinks` is false by default), so a new
  project gets real files, not links back into the kit.
- **git won't follow a link named `.gitignore` or `.gitattributes`**, and it
  warns "unable to access ... Too many levels of symbolic links" on every
  command. So those two links are `template/.gitignore.jinja` and
  `template/.gitattributes.jinja`. git doesn't read files with those names, and
  copier renders any `.jinja` file and drops the suffix. Rendering leaves them
  unchanged as long as they contain no Jinja syntax (`{{`, `{%`, `{#`).
- **On Windows**, git checks links out as small text files holding the path,
  unless symlinks are turned on. Edit the real files, not the links.
