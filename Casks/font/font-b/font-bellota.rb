cask "font-bellota" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bellota"
  name "Bellota"
  desc "Humanist sans serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Bellota"

  font "Bellota-Bold.ttf"
  font "Bellota-BoldItalic.ttf"
  font "Bellota-Italic.ttf"
  font "Bellota-Light.ttf"
  font "Bellota-LightItalic.ttf"
  font "Bellota-Regular.ttf"

  zap :not_required
end
