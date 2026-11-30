cask "font-archivo-narrow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/archivonarrow"
  name "Archivo Narrow"
  desc "Narrow grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Archivo+Narrow"

  font "ArchivoNarrow-Italic[wght].ttf"
  font "ArchivoNarrow[wght].ttf"

  zap :not_required
end
