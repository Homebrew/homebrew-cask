cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4289.3"
  sha256 arm:          "63d1a5728d2e11b85a76911f8eb746dacaabbc516c3f2f5a1d4e02aeaa434806",
         intel:        "599f48c72fb7fc6571666e7a924ef1818c3579fe8f3ad7ac270553d283568888",
         arm64_linux:  "426253c1d47211c4ba35ec63e45a19de62114c0111a33a911250fcf82c438463",
         x86_64_linux: "018b8d402d7fd63852ca4228133c4929c175f4e577ce9f5c4d52399acc9c9a6b"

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
