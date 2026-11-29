cask "font-caacupe-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/caacupeone/CaacupeOne-Regular.ttf"
  name "Caacupe One"
  desc "Display typeface by Magdalena Alonso Rebollo"
  homepage "https://fonts.google.com/specimen/Caacupe+One"

  font "CaacupeOne-Regular.ttf"

  zap :not_required
end
