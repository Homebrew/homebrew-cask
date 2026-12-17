cask "1password-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.44.0"
  sha256 arm:          "b15f25d35c8738532ea9e3cc3fbdc53d69540e4bd7b54d2074fd561451a25f59",
         intel:        "a73a0a149320d5f8c46476518bcdd1e254e2aaf8328554988bb62ff359c19dea",
         arm64_linux:  "8f16080e2a947bdc41b50c1169eb02c1b8a2aacda5a326ffbc67cc3833182c4a",
         x86_64_linux: "1a4ee124f17d306bb280916be7cb51b0ff897944f776f2110d2d19b05b54824c"

  url "https://cache.agilebits.com/dist/1P/op2/pkg/v#{version}/op_#{os}_#{arch}_v#{version}.zip"
  name "1Password CLI"
  desc "Command-line interface for 1Password"
  homepage "https://developer.1password.com/docs/cli"

  livecheck do
    url "https://app-updates.agilebits.com/check/1/0/CLI2/en/0/N"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: [
    "1password-cli@1",
    "1password-cli@beta",
  ]

  binary "op"
  generate_completions_from_executable "op", "completion"

  zap trash: "~/.config/op"
end
