# Contributing to gog-linux-docker-script

Hello, and thank you for being here! Whether a game doesn't start or you have an
idea to make it easier, your help is welcome.

| You want to… | Do this |
| --- | --- |
| Report a bug | Look through the [issues](https://github.com/aljazmc/gog-linux-docker-script/issues) first. If it is new, open one with the command you ran, the whole output, what you expected, and your distribution, graphics card and the name of the game. |
| Suggest an idea | Open an issue before you write the code. Tell us the problem it solves, and we will find the best way together. |
| Fix something | Great! See [Making a change](#making-a-change). |
| Improve the docs | Send a pull request right away. Typos count too. |

New to pull requests? You are welcome here. Open yours even if you are unsure
about something, and say what it is: we will sort it out together.

## Making a change

1. Fork the repository and create a branch from `main`, named after the change,
   such as `fix/installer-with-spaces`.
2. Make **one change**. Two fixes are two pull requests.
3. Try it:

   ```sh
   ./project.sh clean
   ./project.sh start   # installs and starts the game
   ./project.sh start   # only starts it
   shellcheck project.sh
   ```

   Work in a clone without saved games, as `clean` deletes them. GOG has free
   games with a Linux installer, if you need one to try.

   No ShellCheck? [Install
   it](https://github.com/koalaman/shellcheck#installing), or paste the script
   into [shellcheck.net](https://www.shellcheck.net/).

4. Commit it as described in [Commits](#commits).
5. Open a pull request against `main`. Say what you changed, why, and how you
   tried it.

## Coding standards

We are easy-going about questions and strict about code. These rules hold for
every change, whoever makes it:

- **ShellCheck reports nothing.** Fix what it finds; don't silence it. If it is
  wrong, disable that one check on that one line, with a comment that says why.
- **Quote every expansion**, `"$file"`, and declare the variables of a function
  `local`.
- **Fail loudly.** Say on stderr what went wrong and what to do about it, and
  exit with 1.
- **Indent with four spaces**, never with tabs.
- **One script, no dependencies.** `project.sh` needs bash, Docker and the usual
  GNU tools.
- **Nothing on the host.** The script writes only to its own folder.
- **`clean` never deletes what it can't bring back**: the files of this
  repository and the installers. A new file in the repository needs a line in
  `clean()` and one in `.gitignore`.
- **Never commit a game**, its installer or any part of it.
- **Comments say why**, not what. The code already says what.
- **The README stays true.** A change that makes it wrong also corrects it, in
  the same pull request.

## Commits

Commit messages follow [Conventional
Commits](https://www.conventionalcommits.org/en/v1.0.0/), **without exception**.
The history is our changelog, so it has to read like one. A pull request with
other messages waits until they are rewritten.

```
<type>(<optional scope>): <what the commit does>
```

| Type | For | Example |
| --- | --- | --- |
| `feat` | something new that users can do | `feat: check for an installer before starting` |
| `fix` | something that was broken | `fix: run installers with spaces in their names` |
| `docs` | only documentation | `docs: explain how to add a DLC later` |
| `refactor` | code that does the same as before | `refactor: find the installers in one place` |
| `style` | formatting only | `style: indent start() with four spaces` |
| `chore` | images, settings and housekeeping | `chore: ignore the new screenshot` |

1. **Pick the type by what changes for the user**, not by the size of the
   change. A game that starts again is a `fix`, even if the change is one
   letter.
2. **Write an order, in lower case, without a full stop**: `add`, not `added` or
   `adds`.
3. **Be specific.** Someone who reads only this line should know what changed.
4. **Keep it to one line** of at most 72 characters. The reasons go into the
   pull request.
5. **One commit, one change.** If you need an "and", you probably need two
   commits.
6. **Name a scope only if it helps**: the command, as in `fix(clean): …`.
7. **Mark a breaking change** with `!`, as in `feat!:`, and explain in the pull
   request what people have to do.

| Instead of | Write | Because |
| --- | --- | --- |
| `update script` | `fix(clean): keep CONTRIBUTING.md` | It has a type, and says what was wrong. |
| `feat: Added Wayland support.` | `feat: show games on wayland` | An order, in lower case, without a full stop. |
| `chore: fix sound, cleanup` | `fix: pass the sound card to the container` | A bug fix is a `fix`. The cleanup is a commit of its own. |

Got one wrong? `git commit --amend` rewords the last commit, and
`git rebase -i main` the earlier ones.

## Before you open the pull request

- [ ] A game installs, starts, and starts again
- [ ] `./project.sh clean` removes what it should, and nothing else
- [ ] `shellcheck project.sh` reports nothing
- [ ] The README is still true
- [ ] No games or installers are committed
- [ ] Every commit is a Conventional Commit, on one line

Thank you for taking the time. It makes a difference!
