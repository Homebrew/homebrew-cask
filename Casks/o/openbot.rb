cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.95.0"
  sha256 arm:   "eeb7b27b83ab701a1c893882a9da9c70d5aedff8028b78ba5f6899c60ccb3322",
         intel: "35346d10cec04b6c4bb3fc1dd40800d5a2752cb61b97c778272bf4bfbb5e2385"

  url "https://github.com/openbot-hub/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Desktop workspace for persistent AI agents"
  homepage "https://openbot.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
