cask "font-linefont" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/linefont/Linefont%5Bwdth%2Cwght%5D.ttf"
  name "Linefont"
  desc "Font for drawing line charts from text"
  homepage "https://fonts.google.com/specimen/Linefont"

  font "Linefont[wdth,wght].ttf"

  zap :not_required
end
