cask "font-playfair-display-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playfairdisplaysc"
  name "Playfair Display SC"
  desc "Didone serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Playfair+Display+SC"

  font "PlayfairDisplaySC-Black.ttf"
  font "PlayfairDisplaySC-BlackItalic.ttf"
  font "PlayfairDisplaySC-Bold.ttf"
  font "PlayfairDisplaySC-BoldItalic.ttf"
  font "PlayfairDisplaySC-Italic.ttf"
  font "PlayfairDisplaySC-Regular.ttf"

  zap :not_required
end
