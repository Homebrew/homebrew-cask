cask "font-alumni-sans-pinstripe" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alumnisanspinstripe"
  name "Alumni Sans Pinstripe"
  desc "Sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Alumni+Sans+Pinstripe"

  font "AlumniSansPinstripe-Italic.ttf"
  font "AlumniSansPinstripe-Regular.ttf"

  zap :not_required
end
