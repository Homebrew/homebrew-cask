-----

<!-- Do not tick a checkbox if you haven’t performed its action. Honesty is indispensable for a smooth review process. -->
<!-- Use [x] to mark item done before creation, or just click the checkboxes with device pointer after creation -->
<!-- In the following questions `<cask>` is the token of the cask you're editing. -->

After making any changes to a cask, existing or new, verify:

- [x] The submission is for [a stable version](https://docs.brew.sh/Acceptable-Casks#stable-versions) or [documented exception](https://docs.brew.sh/Acceptable-Casks#but-there-is-no-stable-version).
- [ ] `brew audit --cask --online caffeine` is error-free. Not completed: Homebrew rejected the temporary file path, so no audit result is available.
- [x] `brew style --fix caffeine` reports no offenses.

Additionally, if adding a new cask:

Not applicable: this updates the existing `caffeine` cask.

-----

- [x] I did not use AI/LLM to create this PR, or I disclosed the tool/model below and reviewed its output, including [`zap` stanza](https://docs.brew.sh/Cask-Cookbook#stanza-zap) paths; every commit has a human author or co-author and I will answer maintainer questions and review comments myself without AI/LLM.

AI disclosure: ChatGPT Codex assisted with preparing the cask update and this PR description. The version and published SHA-256 were checked against the upstream release. The installed 1.6.4 app’s bundle identifier and sandbox folders, along with legacy Caffeine data paths, were inspected on the user’s Mac. The style check passed. The online audit could not be completed in this environment.

-----
