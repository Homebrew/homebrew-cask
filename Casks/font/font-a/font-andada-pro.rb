cask "font-andada-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/andadapro"
  name "Andada Pro"
  desc "Humanist slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Andada+Pro"

  font "AndadaPro-Italic[wght].ttf"
  font "AndadaPro[wght].ttf"

  zap :not_required
end
