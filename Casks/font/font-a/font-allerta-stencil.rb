cask "font-allerta-stencil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/allertastencil/AllertaStencil-Regular.ttf"
  name "Allerta Stencil"
  desc "Sans serif typeface by Matt McInerney"
  homepage "https://fonts.google.com/specimen/Allerta+Stencil"

  font "AllertaStencil-Regular.ttf"

  zap :not_required
end
