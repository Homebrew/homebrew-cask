cask "font-enriqueta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/enriqueta"
  name "Enriqueta"
  desc "Humanist slab serif typeface by FontFuror"
  homepage "https://fonts.google.com/specimen/Enriqueta"

  font "Enriqueta-Bold.ttf"
  font "Enriqueta-Medium.ttf"
  font "Enriqueta-Regular.ttf"
  font "Enriqueta-SemiBold.ttf"

  zap :not_required
end
