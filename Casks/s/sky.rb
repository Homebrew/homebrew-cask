cask "sky" do
  version "0.5.4"
  sha256 "df92da3eb1b8aae6f578861487869f3c9f579544d1d0ea271a38d17f9e94d919"

  url "https://github.com/jcsalterego/Sky.app/releases/download/#{version}/Sky.#{version}.dmg"
  name "Sky"
  desc "Bluesky Social client"
  homepage "https://github.com/jcsalterego/Sky.app"

  depends_on macos: :sonoma

  app "Sky.app"

  zap trash: [
    "~/Library/Application Scripts/jcsalterego.Sky",
    "~/Library/Containers/jcsalterego.Sky",
  ]
end
