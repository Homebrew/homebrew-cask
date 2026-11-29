cask "font-arvo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/arvo"
  name "Arvo"
  desc "Geometric slab serif typeface by Anton Koovit"
  homepage "https://fonts.google.com/specimen/Arvo"

  font "Arvo-Bold.ttf"
  font "Arvo-BoldItalic.ttf"
  font "Arvo-Italic.ttf"
  font "Arvo-Regular.ttf"

  zap :not_required
end
