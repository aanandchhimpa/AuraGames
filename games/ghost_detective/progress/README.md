# Progress page

The owner follows the project on a page: https://claude.ai/artifact/FPUr1gCrdnJsrqMr9gztz9
(artifact slug `748376db-9a6f-4550-81cd-2d30aab556b6`, private to the owner).

To update it:
1. Edit `progress.json`: task states (`todo`, `doing`, `review`, `done`, `blocked`), notes, `now`, `updated`,
   `inbox` (put the owner's answer in `answer`), and add a line at the top of `log`. Add a phase's tasks
   when the phase starts. Set a phase's `state` to `done` only after its gate is passed.
2. Run `python build.py`. It writes `index.html`.
3. Update the artifact from `index.html` (publish from files, with the slug above and the current
   version from `get_artifact` as `base_version`).

Keep the wording short and plain. The page must say the same as `docs/STATUS.md`.
