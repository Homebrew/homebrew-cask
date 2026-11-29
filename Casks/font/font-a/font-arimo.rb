cask "font-arimo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/arimo"
  name "Arimo"
  desc "Sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Arimo"

  font "Arimo-Italic[wght].ttf"
  font "Arimo[wght].ttf"

  zap :not_required
end
