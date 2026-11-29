cask "font-sirin-stencil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sirinstencil/SirinStencil-Regular.ttf"
  name "Sirin Stencil"
  desc "Stencil typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Sirin+Stencil"

  font "SirinStencil-Regular.ttf"

  zap :not_required
end
