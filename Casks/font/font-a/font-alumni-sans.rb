cask "font-alumni-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alumnisans"
  name "Alumni Sans"
  desc "Sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Alumni+Sans"

  font "AlumniSans-Italic[wght].ttf"
  font "AlumniSans[wght].ttf"

  zap :not_required
end
