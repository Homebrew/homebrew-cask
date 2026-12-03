cask "xdeck" do
  version "4.0"
  sha256 "217f3673f28c0be27dc0a17a8d659e0619ec65ae6db376b8970a0a9f511e2bc7"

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
