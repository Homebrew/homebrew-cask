cask "font-kite-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kiteone/KiteOne-Regular.ttf"
  name "Kite One"
  desc "Humanist sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Kite+One"

  font "KiteOne-Regular.ttf"

  zap :not_required
end
