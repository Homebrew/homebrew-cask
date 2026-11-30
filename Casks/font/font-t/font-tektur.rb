cask "font-tektur" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tektur/Tektur%5Bwdth%2Cwght%5D.ttf"
  name "Tektur"
  desc "Geometric sans serif display typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Tektur"

  font "Tektur[wdth,wght].ttf"

  zap :not_required
end
