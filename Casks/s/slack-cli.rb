cask "slack-cli" do
  arch arm: "arm64", intel: on_system_conditional(macos: "amd64", linux: "64-bit")
  os macos: "macOS", linux: "linux"

  version "4.16.0"
  sha256 arm:          "8042a77a7fe7a71621a426b11113c1db47d146f90a61525c653861797bfe9766",
         intel:        "25c12bad391250e795660e6ca1e86393d595eb423b0f4361b301a8155b3f9c28",
         x86_64_linux: "b18170ee1b76b3650f2640790965a5d5b8c5339a04dc6103c7666341d8dc050c"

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
