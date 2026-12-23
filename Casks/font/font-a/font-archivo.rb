cask "font-archivo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/archivo"
  name "Archivo"
  desc "Grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Archivo"

  font "Archivo-Italic[wdth,wght].ttf"
  font "Archivo[wdth,wght].ttf"

  zap :not_required
end
