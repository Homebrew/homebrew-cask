cask "font-gochi-hand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gochihand/GochiHand-Regular.ttf"
  name "Gochi Hand"
  desc "Informal script typeface by HT Fonts"
  homepage "https://fonts.google.com/specimen/Gochi+Hand"

  font "GochiHand-Regular.ttf"

  zap :not_required
end
