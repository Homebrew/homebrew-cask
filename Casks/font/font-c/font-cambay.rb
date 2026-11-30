cask "font-cambay" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cambay"
  name "Cambay"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Cambay"

  font "Cambay-Bold.ttf"
  font "Cambay-BoldItalic.ttf"
  font "Cambay-Italic.ttf"
  font "Cambay-Regular.ttf"

  zap :not_required
end
