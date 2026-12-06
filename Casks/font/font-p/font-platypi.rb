cask "font-platypi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/platypi"
  name "Platypi"
  desc "Old-style serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Platypi"

  font "Platypi-Italic[wght].ttf"
  font "Platypi[wght].ttf"

  zap :not_required
end
