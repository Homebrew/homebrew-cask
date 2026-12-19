cask "slack-cli" do
  arch arm: "arm64", intel: on_system_conditional(macos: "amd64", linux: "64-bit")
  os macos: "macOS", linux: "linux"

  version "4.17.0"
  sha256 arm:          "c97fe66080a2e93c9b62a6cee0bd59139e943573bd1e4ba5b2fad685c266b7df",
         intel:        "cba082a23995ff3d87b8b11a6b7b0eccd14df0f4a3c224de5bba48738873c45a",
         x86_64_linux: "989e059911e5862a1c6587066788bea6bf4f745e5899356f49f25158bb43f078"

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
