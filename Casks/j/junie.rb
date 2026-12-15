cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4327.4"
  sha256 arm:          "99b7e60e0f07119480d6c081b7904e8cd173ded218e4ae9325903db7e2737f3a",
         intel:        "2ddb9dcd5570af3d000c79d09fe83b7a95700b4d4f1693b153d5da0e89c1e768",
         arm64_linux:  "7b67314e5ef99e2e1c6a530f0abe49d9e6772e036a4b32164bcd9236af718bc1",
         x86_64_linux: "f451ca59c5533d6b9c9092f97022d716af012382d9bdca8827616085fb3d223c"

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
