cask "font-shantell-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/shantellsans"
  name "Shantell Sans"
  desc "Handwritten display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Shantell+Sans"

  font "ShantellSans-Italic[BNCE,INFM,SPAC,wght].ttf"
  font "ShantellSans[BNCE,INFM,SPAC,wght].ttf"

  zap :not_required
end
