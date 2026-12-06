cask "font-big-shoulders-stencil-display-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersstencildisplaysc/BigShouldersStencilDisplaySC%5Bwght%5D.ttf"
  name "Big Shoulders Stencil Display SC"
  desc "Condensed American Gothic stencil display face with small capitals"
  homepage "https://github.com/xotypeco/big_shoulders"

  font "BigShouldersStencilDisplaySC[wght].ttf"

  zap :not_required
end
