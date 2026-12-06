cask "font-gluten" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gluten/Gluten%5Bslnt%2Cwght%5D.ttf"
  name "Gluten"
  desc "Informal script display typeface with variable weight and slant"
  homepage "https://fonts.google.com/specimen/Gluten"

  font "Gluten[slnt,wght].ttf"

  zap :not_required
end
