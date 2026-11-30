cask "font-roboto-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/robotoserif"
  name "Roboto Serif"
  desc "Serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Roboto+Serif"

  font "RobotoSerif-Italic[GRAD,opsz,wdth,wght].ttf"
  font "RobotoSerif[GRAD,opsz,wdth,wght].ttf"

  zap :not_required
end
