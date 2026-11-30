cask "font-montserrat-underline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/montserratunderline"
  name "Montserrat Underline"
  desc "Geometric sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Montserrat+Underline"

  font "MontserratUnderline-Italic[wght].ttf"
  font "MontserratUnderline[wght].ttf"

  zap :not_required
end
