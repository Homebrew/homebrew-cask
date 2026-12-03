cask "1password-cli@beta" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.45.0-beta.01"
  sha256 arm:          "284b75aeb3c8b1ed8b826c9f48ec03e291aa01256eba5d2dcac22d359605e6d4",
         intel:        "5a340177ffb668417a1eac8d24f83b2fee3ce9d585f48879d28f63283dc92424",
         arm64_linux:  "8a41de047c22bb80d2fed43703f811dc9fa37683cf5679ea9e89a367b2895355",
         x86_64_linux: "c0bbd60d83d937840427d95753ce85a20bb28de2fa782f59f46df0715ade22e5"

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
