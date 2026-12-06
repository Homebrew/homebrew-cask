cask "font-quattrocento-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/quattrocentosans"
  name "Quattrocento Sans"
  desc "Humanist sans serif typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Quattrocento+Sans"

  font "QuattrocentoSans-Bold.ttf"
  font "QuattrocentoSans-BoldItalic.ttf"
  font "QuattrocentoSans-Italic.ttf"
  font "QuattrocentoSans-Regular.ttf"

  zap :not_required
end
