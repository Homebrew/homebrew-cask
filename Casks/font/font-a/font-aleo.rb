cask "font-aleo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/aleo"
  name "Aleo"
  desc "Humanist slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Aleo"

  font "Aleo-Italic[wght].ttf"
  font "Aleo[wght].ttf"

  zap :not_required
end
