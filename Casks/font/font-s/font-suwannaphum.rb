cask "font-suwannaphum" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/suwannaphum"
  name "Suwannaphum"
  desc "Geometric slab serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Suwannaphum"

  font "Suwannaphum-Black.ttf"
  font "Suwannaphum-Bold.ttf"
  font "Suwannaphum-Light.ttf"
  font "Suwannaphum-Regular.ttf"
  font "Suwannaphum-Thin.ttf"

  zap :not_required
end
