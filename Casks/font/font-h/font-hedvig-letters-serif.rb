cask "font-hedvig-letters-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hedviglettersserif/HedvigLettersSerif%5Bopsz%5D.ttf"
  name "Hedvig Letters Serif"
  desc "Old-style serif typeface with variable optical size"
  homepage "https://fonts.google.com/specimen/Hedvig+Letters+Serif"

  font "HedvigLettersSerif[opsz].ttf"

  zap :not_required
end
