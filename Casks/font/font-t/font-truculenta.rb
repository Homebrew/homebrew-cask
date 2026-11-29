cask "font-truculenta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/truculenta/Truculenta%5Bopsz%2Cwdth%2Cwght%5D.ttf"
  name "Truculenta"
  desc "Grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Truculenta"

  font "Truculenta[opsz,wdth,wght].ttf"

  zap :not_required
end
