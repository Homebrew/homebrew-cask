cask "font-onest" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/onest/Onest%5Bwght%5D.ttf"
  name "Onest"
  desc "Neo-grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Onest"

  font "Onest[wght].ttf"

  zap :not_required
end
