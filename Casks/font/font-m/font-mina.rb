cask "font-mina" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mina"
  name "Mina"
  desc "Squarish sans serif typeface for Bengali and Latin"
  homepage "https://fonts.google.com/specimen/Mina"

  font "Mina-Bold.ttf"
  font "Mina-Regular.ttf"

  zap :not_required
end
