# homebrew-quickai

[Homebrew](https://brew.sh) tap for [QuickAI](https://github.com/everybodyai/quickai), a free, open source desktop
application that runs AI models on your own computer.

## Linux (x86-64)

```sh
brew install everybodyai/quickai/quickai
```

Then start it with `quickai`.

## macOS 13.3 or later (Apple silicon and Intel)

```sh
brew install --cask everybodyai/quickai/quickai-app
```

QuickAI for macOS has **not been tried on a real Mac yet**, and it is not signed with an Apple Developer ID: macOS will not
open it the first time. To allow it, open **System Settings > Privacy & Security**, scroll down to the line about QuickAI
and press **Open Anyway**. Please [say](https://github.com/everybodyai/quickai/issues) what works and what does not.

---

Both install the application alone. On the first start it offers llama.cpp and models to download. Update with
`brew upgrade`. Problems with the application belong in the
[main project](https://github.com/everybodyai/quickai/issues); problems with installing it belong here.
