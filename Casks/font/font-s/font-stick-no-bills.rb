cask "font-stick-no-bills" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sticknobills/StickNoBills%5Bwght%5D.ttf"
  name "Stick No Bills"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Stick+No+Bills"

  font "StickNoBills[wght].ttf"

  zap :not_required
end
