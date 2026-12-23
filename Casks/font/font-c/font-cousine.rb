cask "font-cousine" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cousine"
  name "Cousine"
  desc "Monospaced typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Cousine"

  font "Cousine-Bold.ttf"
  font "Cousine-BoldItalic.ttf"
  font "Cousine-Italic.ttf"
  font "Cousine-Regular.ttf"

  zap :not_required
end
