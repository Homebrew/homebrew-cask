cask "font-cinzel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cinzel/Cinzel%5Bwght%5D.ttf"
  name "Cinzel"
  desc "Old-style serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Cinzel"

  font "Cinzel[wght].ttf"

  zap :not_required
end
