cask "font-genos" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/genos"
  name "Genos"
  desc "Squarish sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Genos"

  font "Genos-Italic[wght].ttf"
  font "Genos[wght].ttf"

  zap :not_required
end
