cask "font-big-shoulders-inline-text-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersinlinetextsc/BigShouldersInlineTextSC%5Bwght%5D.ttf"
  name "Big Shoulders Inline Text SC"
  desc "Condensed American Gothic inline text face with small capitals"
  homepage "https://github.com/xotypeco/big_shoulders"

  font "BigShouldersInlineTextSC[wght].ttf"

  zap :not_required
end
