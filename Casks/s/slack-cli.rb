cask "slack-cli" do
  arch arm: "arm64", intel: on_system_conditional(macos: "amd64", linux: "64-bit")
  os macos: "macOS", linux: "linux"

  version "4.15.0"
  sha256 arm:          "a1e9d60ed087d86710aeff2b184064b1509f699c4638ddc616ea5195e150b97a",
         intel:        "f6c6e8fe0b5b04fd5b974b8c80cc50f1f5e41b7ed0c794291488f2e5b0d2b96b",
         x86_64_linux: "42577facb7d43ef2988843defee7ccb080502eebe463508e5d91ced9f1fac122"

  on_linux do
    depends_on arch: :x86_64
  end

  url "https://downloads.slack-edge.com/slack-cli/slack_cli_#{version}_#{os}_#{arch}.tar.gz"
  name "Slack CLI"
  desc "CLI to create, run, and deploy Slack apps"
  homepage "https://docs.slack.dev/tools/slack-cli/"

  livecheck do
    url "https://docs.slack.dev/tools/metadata.json"
    strategy :json do |json|
      json.dig("slack-cli", "releases")&.map { |release| release["version"] }
    end
  end

  binary "bin/slack"

  zap trash: "~/.slack"
end
