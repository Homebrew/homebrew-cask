cask "wizcli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.89.0"
  sha256 arm:          "1009c88c33036ceadac4fc39ebf6c82f3eeda7fe41e7abc7e1068d0ffc778107",
         intel:        "67e957fd505231272caf0f8ccec9c527b23bd035f0140626999ef7d7234dd78b",
         arm64_linux:  "8de68bd7a72a37a08ef8f593841f0b614996f1a6d9c878dd3ea9f6c5398246d1",
         x86_64_linux: "6309ab1f128c801cf1ae9ec9d1a27b9c7302046cff0651faa50716587a5221b4"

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
