cask "font-amarna" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/amarna"
  name "Amarna"
  desc "Glyphic sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Amarna"

  font "Amarna-Italic[wght].ttf"
  font "Amarna[wght].ttf"

  zap :not_required
end
