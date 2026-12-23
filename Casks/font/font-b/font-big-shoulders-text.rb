cask "font-big-shoulders-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshoulderstext/BigShouldersText%5Bwght%5D.ttf"
  name "Big Shoulders Text"
  desc "Condensed American Gothic text face"
  homepage "https://fonts.google.com/specimen/Big+Shoulders+Text"

  font "BigShouldersText[wght].ttf"

  zap :not_required
end
