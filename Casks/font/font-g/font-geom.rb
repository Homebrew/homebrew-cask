cask "font-geom" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/geom"
  name "Geom"
  desc "Geometric sans serif typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/Geom"

  font "Geom-Italic[wght].ttf"
  font "Geom[wght].ttf"

  zap :not_required
end
