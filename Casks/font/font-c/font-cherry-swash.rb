cask "font-cherry-swash" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cherryswash"
  name "Cherry Swash"
  desc "Humanist slab serif display typeface by Nataliya Kasatkina"
  homepage "https://fonts.google.com/specimen/Cherry+Swash"

  font "CherrySwash-Bold.ttf"
  font "CherrySwash-Regular.ttf"

  zap :not_required
end
