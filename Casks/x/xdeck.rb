cask "xdeck" do
  version "4.1"
  sha256 "6a935960f1ddd13174820ea0be5bac50b927c5992d1db169bb531b596550c746"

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
