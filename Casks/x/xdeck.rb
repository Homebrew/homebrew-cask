cask "xdeck" do
  version "3.4"
  sha256 "27ae8ff0141c533bd1b6cdc1d6865663762a7513f58a314ee989afdea4a8674e"

  url "https://github.com/morishin/XDeck/releases/download/#{version}/XDeck-#{version}.zip"
  name "XDeck"
  desc "TweetDeck-style X/Twitter client"
  homepage "https://github.com/morishin/XDeck"

  depends_on macos: :ventura

  app "XDeck.app"

  zap trash: "~/Library/Containers/me.morishin.XDeck"
end
