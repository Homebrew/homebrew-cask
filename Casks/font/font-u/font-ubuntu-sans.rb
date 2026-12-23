cask "font-ubuntu-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ufl/ubuntusans"
  name "Ubuntu Sans"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ubuntu+Sans"

  font "UbuntuSans-Italic[wdth,wght].ttf"
  font "UbuntuSans[wdth,wght].ttf"

  zap :not_required
end
