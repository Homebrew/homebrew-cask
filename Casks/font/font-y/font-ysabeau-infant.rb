cask "font-ysabeau-infant" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ysabeauinfant"
  name "Ysabeau Infant"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ysabeau+Infant"

  font "YsabeauInfant-Italic[wght].ttf"
  font "YsabeauInfant[wght].ttf"

  zap :not_required
end
