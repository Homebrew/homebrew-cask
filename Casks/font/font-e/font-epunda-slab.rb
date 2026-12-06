cask "font-epunda-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/epundaslab"
  name "Epunda Slab"
  desc "Humanist slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Epunda+Slab"

  font "EpundaSlab-Italic[wght].ttf"
  font "EpundaSlab[wght].ttf"

  zap :not_required
end
