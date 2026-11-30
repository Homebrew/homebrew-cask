cask "font-labrada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/labrada"
  name "Labrada"
  desc "Serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Labrada"

  font "Labrada-Italic[wght].ttf"
  font "Labrada[wght].ttf"

  zap :not_required
end
