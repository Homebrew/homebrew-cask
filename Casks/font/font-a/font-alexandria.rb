cask "font-alexandria" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alexandria/Alexandria%5Bwght%5D.ttf"
  name "Alexandria"
  desc "Sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Alexandria"

  font "Alexandria[wght].ttf"

  zap :not_required
end
