cask "wizcli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.91.0"
  sha256 arm:          "bc19c23818b287310af3815829fbcf4471414551a6bbe4c2fbfa7eaf6f9e2b8e",
         intel:        "3aaf80db1d69b11e4d641525b979465ef32b11294e62759904f634db79a6ac8c",
         arm64_linux:  "8668338a75cf39c247e9d0bd6c6abf613d98816a40ac0d7c1bf7c7f4124f3b4a",
         x86_64_linux: "9abdc2b10e64a33853d08d7937308789c767810a93750fde5a6cc4fd8151ee0e"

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
