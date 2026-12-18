cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261218120008-9d4a44f63369"
  sha256 arm:          "00bc0a050f998745499ea6fcc5aabb5c88939ca01a22d0fd540e4717247b32f0",
         intel:        "35e2e431a0e2101cf8b8fe62ea8e7ecae2aae4e589042668598e123575c94ddb",
         arm64_linux:  "97bf4e6552619fbe7aed37b31e8003a38a63b8941c7fda26feaca4c3dc46599e",
         x86_64_linux: "c1baffd9d2fcc18b5a49c333dcba3a73b31de9a082ec447544c541fdc2d9f34f"

  url "https://dl.akuity.io/akuity-cli/v#{version}/#{os}/#{arch}/akuity"
  name "Akuity"
  desc "Management tool for the Akuity Platform"
  homepage "https://akuity.io/"

  livecheck do
    url "https://dl.akuity.io/akuity-cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
  end

  binary "akuity"

  zap trash: "~/.config/akuity"
end
