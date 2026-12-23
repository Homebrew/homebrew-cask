cask "font-caudex" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/caudex"
  name "Caudex"
  desc "Venetian serif typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/Caudex"

  font "Caudex-Bold.ttf"
  font "Caudex-BoldItalic.ttf"
  font "Caudex-Italic.ttf"
  font "Caudex-Regular.ttf"

  zap :not_required
end
