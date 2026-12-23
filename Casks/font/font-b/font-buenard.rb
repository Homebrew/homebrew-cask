cask "font-buenard" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/buenard/Buenard%5Bwght%5D.ttf"
  name "Buenard"
  desc "Old-style serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Buenard"

  font "Buenard[wght].ttf"

  zap :not_required
end
