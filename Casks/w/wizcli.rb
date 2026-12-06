cask "wizcli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.88.0"
  sha256 arm:          "ad3a167e8baf877c6df791821bb8201d652be675e836f2658b30cb1091cba062",
         intel:        "f8e18a58d4f242368888e9c0a401399e8c5514b8402b1945f0d28b54d472af8d",
         arm64_linux:  "03404a0c5ed5370907f27282236dc1017a29ff5e5b0b9a3969c0556e37ce5519",
         x86_64_linux: "9374f93c7d2ed6ab99058136921e68c1971cd5d2268016c8789a31f8441f6317"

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
