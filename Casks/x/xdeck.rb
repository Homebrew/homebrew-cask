cask "xdeck" do
  version "4.2"
  sha256 "ac65f9bf6d3002fcef72b8a3a957a8f7d51e1b9b38c4ea9133ebfbb235c94103"

  url "https://github.com/morishin/XDeck/releases/download/#{version}/XDeck-#{version}.zip"
  name "XDeck"
  desc "TweetDeck-style X/Twitter client"
  homepage "https://github.com/morishin/XDeck"

  depends_on macos: :ventura

  app "XDeck.app"

  zap trash: [
    "~/Library/Application Scripts/me.morishin.XDeck",
    "~/Library/Containers/me.morishin.XDeck",
  ]
end
