cask "font-battambang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/battambang"
  name "Battambang"
  desc "Geometric slab serif display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Battambang"

  font "Battambang-Black.ttf"
  font "Battambang-Bold.ttf"
  font "Battambang-Light.ttf"
  font "Battambang-Regular.ttf"
  font "Battambang-Thin.ttf"

  zap :not_required
end
