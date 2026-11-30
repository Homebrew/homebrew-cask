cask "font-exo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/exo"
  name "Exo"
  desc "Squarish sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Exo"

  font "Exo-Italic[wght].ttf"
  font "Exo[wght].ttf"

  zap :not_required
end
