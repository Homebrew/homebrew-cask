cask "font-big-shoulders-inline-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersinlinedisplay/BigShouldersInlineDisplay%5Bwght%5D.ttf"
  name "Big Shoulders Inline Display"
  desc "Condensed American Gothic inline display face"
  homepage "https://fonts.google.com/specimen/Big+Shoulders+Inline+Display"

  font "BigShouldersInlineDisplay[wght].ttf"

  zap :not_required
end
