cask "font-nata-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/natasans/NataSans%5Bwght%5D.ttf"
  name "Nata Sans"
  desc "Grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Nata+Sans"

  font "NataSans[wght].ttf"

  zap :not_required
end
