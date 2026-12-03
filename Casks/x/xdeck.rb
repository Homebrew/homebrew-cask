cask "xdeck" do
  version "3.7"
  sha256 "57544f194d075b54a745b700b7d1960b580991d3ef05126d37e1316bc200bf8e"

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
