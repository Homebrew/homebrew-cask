cask "font-outfit" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/outfit/Outfit%5Bwght%5D.ttf"
  name "Outfit"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Outfit"

  font "Outfit[wght].ttf"

  zap :not_required
end
