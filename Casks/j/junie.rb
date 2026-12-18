cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4327.8"
  sha256 arm:          "fdf70c695aaa1df2a999663aa535fef3c852c8c218f30c73b66fcae16a127a0c",
         intel:        "66f016f873feba0711726900e5e949f79534c5fe981ad22f1778a43d43dfca2d",
         arm64_linux:  "d3522296ccc9a8b05b13e2e6c7a210ea9bc2ad96095d153f9220a5dcabc323a8",
         x86_64_linux: "24294025fb86118a888a5ca18cf218fd38184250787f612b9b4f7627f06a645f"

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
