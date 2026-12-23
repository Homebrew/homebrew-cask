cask "font-big-shoulders-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersdisplay/BigShouldersDisplay%5Bwght%5D.ttf"
  name "Big Shoulders Display"
  desc "Condensed American Gothic display face"
  homepage "https://fonts.google.com/specimen/Big+Shoulders+Display"

  font "BigShouldersDisplay[wght].ttf"

  zap :not_required
end
