cask "font-big-shoulders-inline-display-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersinlinedisplaysc/BigShouldersInlineDisplaySC%5Bwght%5D.ttf"
  name "Big Shoulders Inline Display SC"
  desc "Condensed American Gothic inline display face with small capitals"
  homepage "https://github.com/xotypeco/big_shoulders"

  font "BigShouldersInlineDisplaySC[wght].ttf"

  zap :not_required
end
