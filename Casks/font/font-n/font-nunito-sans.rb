cask "font-nunito-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/nunitosans"
  name "Nunito Sans"
  desc "Rounded sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Nunito+Sans"

  font "NunitoSans-Italic[YTLC,opsz,wdth,wght].ttf"
  font "NunitoSans[YTLC,opsz,wdth,wght].ttf"

  zap :not_required
end
