cask "junie" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "4289.5"
  sha256 arm:          "45f063157c4c808f9ed61beba890af68fc963c70c2a5161a57da2af79909d4c9",
         intel:        "b8790e9b50f197f3b18b9633bd5fda820958bb732e953cdf750060578f74e8fd",
         arm64_linux:  "80e803d4bc5f15746d5344fe303d27ba68dc4985fc2bc0bb8fc17b221ed143e5",
         x86_64_linux: "0d9bfa5429e834d079dde4450d19b5296534ba9e6b5eccaa38b72539b6edf082"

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
