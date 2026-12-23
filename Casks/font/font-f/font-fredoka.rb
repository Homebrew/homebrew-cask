cask "font-fredoka" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fredoka/Fredoka%5Bwdth%2Cwght%5D.ttf"
  name "Fredoka"
  desc "Rounded sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Fredoka"

  font "Fredoka[wdth,wght].ttf"

  zap :not_required
end
