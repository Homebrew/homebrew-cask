cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4327.12"
  sha256 arm:          "14550dc3d01909b499bfb8190d26125485a8da08ec7c86331ecd537bd6458f69",
         intel:        "a54152f5d086bf55970ea362a25f09fdb9959926b37f69b8d97068a079390299",
         arm64_linux:  "4bcd6f997f9415bdf88c0627e2ca01dae5e82f5274a80af0c085d786103ad508",
         x86_64_linux: "7c6ff49a85430448232d230a1d2115e1fdacf2767afbfe2a02196adedfa3a4c1"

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
