cask "font-big-shoulders-stencil-text-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersstenciltextsc/BigShouldersStencilTextSC%5Bwght%5D.ttf"
  name "Big Shoulders Stencil Text SC"
  desc "Condensed American Gothic stencil text face with small capitals"
  homepage "https://github.com/xotypeco/big_shoulders"

  font "BigShouldersStencilTextSC[wght].ttf"

  zap :not_required
end
