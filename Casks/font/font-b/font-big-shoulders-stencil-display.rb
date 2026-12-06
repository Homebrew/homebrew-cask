cask "font-big-shoulders-stencil-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersstencildisplay/BigShouldersStencilDisplay%5Bwght%5D.ttf"
  name "Big Shoulders Stencil Display"
  desc "Condensed American Gothic stencil display face"
  homepage "https://fonts.google.com/specimen/Big+Shoulders+Stencil+Display"

  font "BigShouldersStencilDisplay[wght].ttf"

  zap :not_required
end
