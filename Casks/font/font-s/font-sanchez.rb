cask "font-sanchez" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sanchez"
  name "Sanchez"
  desc "Humanist slab serif typeface by Daniel Hernandez"
  homepage "https://fonts.google.com/specimen/Sanchez"

  font "Sanchez-Italic.ttf"
  font "Sanchez-Regular.ttf"

  zap :not_required
end
