cask "1password-cli@beta" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.45.0-beta.02"
  sha256 arm:          "a46c25137e79cdff505e5a5556bf19733a2519fe5d513f9b7a98b0d0a89ae8da",
         intel:        "19c2748e1b88713db9730bdb275407db9282523480dab4c836755d93c531bd4d",
         arm64_linux:  "696a31292bb9077e28b1a9717c47963088e886b718fe2b6e15e4c3050d5b75c5",
         x86_64_linux: "4323df123dfbe074797349b64b5aadee74fd89b41560316f7f91b792d6a8b932"

  url "https://cache.agilebits.com/dist/1P/op2/pkg/v#{version}/op_#{os}_#{arch}_v#{version}.zip"
  name "1Password CLI"
  desc "Command-line helper for the 1Password password manager"
  homepage "https://developer.1password.com/docs/cli"

  livecheck do
    url "https://app-updates.agilebits.com/check/1/0/CLI2/en/0/Y"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "1password-cli",
    "1password-cli@1",
  ]

  binary "op"

  zap trash: "~/.config/op"
end
