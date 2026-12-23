cask "wizcli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.90.0"
  sha256 arm:          "44627e8e092d65b3b67f23e2ec46a4bf1ef5bcafecfb245e36646441edb17db4",
         intel:        "3693409764a5e0894d75bcf14b05ecbc80b7d1fa6525e09881d36428822d5729",
         arm64_linux:  "384af62f7d0f03e9a216db9ddbf80404b736ac328a1f9f7e45842fe4c9acd2d4",
         x86_64_linux: "d106519a0c2400a3dcb2dbbbbcf553d4325cb704e10db545f33bed71d097b384"

  url "https://downloads.wiz.io/v#{version.major}/wizcli/#{version}/wizcli-#{os}-#{arch}"
  name "Wiz CLI"
  desc "CLI for interacting with the Wiz platform"
  homepage "https://www.wiz.io/"

  livecheck do
    url "https://downloads.wiz.io/v#{version.major}/wizcli/latest/wizcli-version"
    regex(/cli:\s"(\d+(?:\.\d+)+)/i)
  end

  binary "wizcli-#{os}-#{arch}", target: "wizcli"

  zap trash: "~/.wiz"
end
