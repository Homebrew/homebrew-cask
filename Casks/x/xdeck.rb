cask "xdeck" do
  version "3.5"
  sha256 "df98086a936ab111b33d00b452536d64bdab5e729b1f7146f26b12d1a94f277a"

  url "https://github.com/morishin/XDeck/releases/download/#{version}/XDeck-#{version}.zip"
  name "XDeck"
  desc "TweetDeck-style X/Twitter client"
  homepage "https://github.com/morishin/XDeck"

  depends_on macos: :ventura

  app "XDeck.app"

  zap trash: "~/Library/Containers/me.morishin.XDeck"
end
