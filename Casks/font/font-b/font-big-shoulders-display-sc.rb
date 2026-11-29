cask "font-big-shoulders-display-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersdisplaysc/BigShouldersDisplaySC%5Bwght%5D.ttf"
  name "Big Shoulders Display SC"
  desc "Condensed American Gothic display face with small capitals"
  homepage "https://github.com/xotypeco/big_shoulders"

  font "BigShouldersDisplaySC[wght].ttf"

  zap :not_required
end
