cask "font-big-shoulders-stencil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshouldersstencil/BigShouldersStencil%5Bopsz%2Cwght%5D.ttf"
  name "Big Shoulders Stencil"
  desc "Condensed American Gothic stencil text face"
  homepage "https://fonts.google.com/specimen/Big+Shoulders+Stencil"

  font "BigShouldersStencil[opsz,wght].ttf"

  zap :not_required
end
