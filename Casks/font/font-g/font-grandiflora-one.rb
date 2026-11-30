cask "font-grandiflora-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/grandifloraone/GrandifloraOne-Regular.ttf"
  name "Grandiflora One"
  desc "Geometric slab serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Grandiflora+One"

  font "GrandifloraOne-Regular.ttf"

  zap :not_required
end
