cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4327.11"
  sha256 arm:          "32abe586c11bfc275f9c76d40d8c92e045b46397673d0f9422a87cb14efc2084",
         intel:        "b3e98d0d444bb71e596644de2e0301057b62f1f5fca86f79e110bcc15e2cd8eb",
         arm64_linux:  "d070bba951c82a686efa04ca80fd2da8ae7f9c64faf36f2d783032488a7b9681",
         x86_64_linux: "2b134358d379f2874e02d9c6f867f733bd14d3b98023f4ab06ee6266defd495e"

  on_macos do
    binary "Applications/junie.app/Contents/MacOS/junie"
  end
  on_linux do
    binary "junie-app/bin/junie"
  end

  url "https://github.com/JetBrains/junie/releases/download/#{version}/junie-release-#{version}-#{os}-#{arch}.zip"
  name "Junie"
  desc "AI coding agent by JetBrains"
  homepage "https://junie.jetbrains.com/"

  livecheck do
    url "https://raw.githubusercontent.com/jetbrains-junie/junie/main/update-info.jsonl"
    regex(/"version"\s*:\s*"(\d+(?:\.\d+)+)"/i)
  end

  zap trash: [
    "~/.junie",
    "~/.local/share/junie",
  ]
end
