cask "wizcli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.87.0"
  sha256 arm:          "ecb16d3770506251aa1017bf6b46a9a28f3245314c66adba97ff5ddbbf96b172",
         intel:        "28263ea8cfaaf52672ebc3f81fe0cc733a0df94ac6ffa11c82fe545b5bd6e1d0",
         arm64_linux:  "7a321f3b94434539cb020689fbb43bb941a7051b93f1205ae8b0304a46b07250",
         x86_64_linux: "efd3ec263dba3cdd5ba794f495156c9486093e22a4970a3eb3e1c0bc295dbfad"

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
