cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4231.3"
  sha256 arm:          "19018a64352ece5647e7c44a96f6c9560e4da26a381dcf9bfe254bbe8113ce8b",
         intel:        "e0a520a4d5f855deeac1ead69b7ce89a2a83f5149cccc94e5b6ce8876bf90d61",
         arm64_linux:  "f25716d51928dcc5b9c961e88a9a88b79fc50aeb4dffec5ef02a842557c21221",
         x86_64_linux: "9f8e2c58e9c309d7a093e82b77bdd24c7f8fee71ee373d7b52062303f102b26c"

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
