cask "font-varta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/varta/Varta%5Bwght%5D.ttf"
  name "Varta"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Varta"

  font "Varta[wght].ttf"

  zap :not_required
end
