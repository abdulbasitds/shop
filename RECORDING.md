# Recording: CI with GitHub Actions and agent PR review (lesson 17)

All three takes are done by the studio. The author does not record anything for this lesson. Do not speak in a take: the studio adds the voice. Wait 1 second before the first action and 2 seconds after the last.

The storyboard has no clip scene. The pages and runs in scenes 5, 21, 22, 25, 27, 28 and 29 are drawn by the studio. They are not real GitHub pages. Do not present the red check or the review comment as a real run.

## Before you record

- Window 1920x1080, large font (about 18 pt in the terminal), notifications off.
- Close every panel that is not needed. In the browser, close other tabs and extensions.
- Terminal takes: stand in `~/dbt-lab/shop` with a clear screen. Browser takes: the browser is already signed in to the course account `abdulbasitds`.
- Never show a token, a key or a credential file.
- Reset command before every take (terminal takes, once the take-02 setup exists):

```sh
git reset --hard start && git clean -fd
```

- Starting state of the project: the end of lesson 16. 4 seeds, 9 models, 28 tests (`dbt ls`), branch `main`, everything committed, no remote, no `.github` folder. `git status --short` prints nothing.

## take-01-create-repo.mp4

Browser only. For scene 5. About 40 seconds.

Goal: create the empty public repository `shop` on the course account `abdulbasitds`.

Start: the browser is signed in. Nothing to serve. The project is not on screen.

### Step 1. Open GitHub
Open https://github.com/ and hold 2 seconds. Hover the plus button at the top right, click it, and hold the open menu 2 seconds.

### Step 2. New repository
Click `New repository` in the menu. Wait until the page `Create a new repository` shows. Hold 2 seconds.

### Step 3. Name it
Click the field `Repository name` and type:

```
shop
```

Wait until GitHub says the name is available. Hold 2 seconds. If it says the repository already exists on this account, stop the take and report it. Do not choose another name and do not delete anything.

### Step 4. Public
Make sure the visibility is `Public`. If it is a drop-down, open it and choose `Public`. Hover it and hold 3 seconds.

### Step 5. No README
Scroll to the README setting. Leave it off. Also leave .gitignore and license at none. Hover the README setting and hold 3 seconds.

### Step 6. Create
Click `Create repository`. Wait for the empty repository page with the quick setup box.

### Step 7. The address
Make sure `HTTPS` is selected in the quick setup box. Hover the address `https://github.com/abdulbasitds/shop.git` and hold 4 seconds.

On screen at the end: the empty public repository `abdulbasitds/shop` with its HTTPS address. Do not open Settings, and do not create any file.

## take-02-push-main.mp4

Terminal only. For scene 7. About 25 seconds.

Goal: connect the finished local project to GitHub and push `main`.

Start: `~/dbt-lab/shop` set up off camera from the course files as at the end of lesson 16. Branch `main`, everything committed, no remote, no `.github` folder, clear screen. Check `dbt ls` shows 9 models, 4 seeds, 28 tests. The container can push without a password.

### Step 1. Name the remote

```
git remote add origin https://github.com/abdulbasitds/shop.git
```

It prints nothing. Hold 3 seconds.

### Step 2. Name the branch

```
git branch -M main
```

It prints nothing. Hold 3 seconds.

### Step 3. Push

```
git push -u origin main
```

Wait until it finishes with `* [new branch]      main -> main`. Hold 5 seconds. If GitHub rejects the push, stop and report the message. Never use force.

On screen at the end: all three commands and the line `main -> main`.

## take-03-push-workflows.mp4

Terminal only. For scene 17. About 25 seconds.

Goal: add the two workflow files and push them to `main`.

Start: `~/dbt-lab/shop` as take 2 left it, on `main`, already pushed. Off camera, write these two files letter by letter, do not commit them, then clear the screen. Copies are in `downloads/.github/workflows/`.

`.github/workflows/dbt-ci.yml`:

```yaml
name: dbt CI
on: pull_request
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install dbt-core dbt-duckdb
      # The models read sources, so dbt does not know they need the seeds.
      - run: dbt seed
      - run: dbt build --exclude resource_type:seed
```

`.github/workflows/claude-review.yml`:

```yaml
name: Claude review
on:
  pull_request:
    types: [opened, synchronize]
jobs:
  review:
    # Pull requests from forks do not get the API key, so skip them.
    if: github.event.pull_request.head.repo.full_name == github.repository
    runs-on: ubuntu-latest
    permissions:
      contents: read
      pull-requests: write
      id-token: write
    steps:
      - uses: actions/checkout@v4
      - uses: anthropics/claude-code-action@v1
        with:
          anthropic_api_key: ${{ secrets.ANTHROPIC_API_KEY }}
          prompt: |
            PR number: ${{ github.event.pull_request.number }}
            Review the diff against the rules in CLAUDE.md.
            Say which dbt tests this change could break, and why.
            Post one short comment with gh pr comment.
          claude_args: |
            --allowedTools "Bash(gh pr comment:*),Bash(gh pr diff:*)"
```

### Step 1. Show the two files

```
ls .github/workflows
```

Hold 3 seconds.

### Step 2. Add them

```
git add .github
```

Hold 2 seconds.

### Step 3. Commit

```
git commit -m "Add CI workflows"
```

It says 2 files changed. Hold 3 seconds.

### Step 4. Push to main

```
git push
```

Wait for the line that ends in `main -> main`. Hold 5 seconds. If GitHub rejects the push, stop and report the message. Never use force.

On screen at the end: the commit and the finished push. Stop there. Do not create a branch and do not open a pull request. Never show a token or a key.

## When you are done

Upload the three takes on the project page under "Your files". They also show on the tutorial's page once it exists. Then tell the producer by name that the takes are uploaded.

## Resources to upload

- `.gitignore`
- `.github/workflows/dbt-ci.yml` (copy in `downloads/.github/workflows/dbt-ci.yml`)
- `.github/workflows/claude-review.yml` (copy in `downloads/.github/workflows/claude-review.yml`)
- `resources/prompts/lesson-17.md` (copy in `downloads/resources/prompts/lesson-17.md`)
