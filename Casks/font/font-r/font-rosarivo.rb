cask "font-rosarivo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rosarivo"
  name "Rosarivo"
  desc "Venetian serif typeface by Pablo Ugerman"
  homepage "https://fonts.google.com/specimen/Rosarivo"

  font "Rosarivo-Italic.ttf"
  font "Rosarivo-Regular.ttf"

  zap :not_required
end
