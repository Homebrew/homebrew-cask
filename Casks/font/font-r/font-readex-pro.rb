cask "font-readex-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/readexpro/ReadexPro%5BHEXP%2Cwght%5D.ttf"
  name "Readex Pro"
  desc "Geometric sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Readex+Pro"

  font "ReadexPro[HEXP,wght].ttf"

  zap :not_required
end
