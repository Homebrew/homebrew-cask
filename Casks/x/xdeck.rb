cask "xdeck" do
  version "4.3"
  sha256 "893bfaced9eaa600a84a3a0b6043ba0b11bfb5de0f2433d0d7e3906858127fb2"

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
