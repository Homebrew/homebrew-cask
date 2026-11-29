cask "font-pontano-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pontanosans/PontanoSans%5Bwght%5D.ttf"
  name "Pontano Sans"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Pontano+Sans"

  font "PontanoSans[wght].ttf"

  zap :not_required
end
