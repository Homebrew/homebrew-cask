cask "font-yanone-kaffeesatz" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yanonekaffeesatz/YanoneKaffeesatz%5Bwght%5D.ttf"
  name "Yanone Kaffeesatz"
  desc "Humanist sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Yanone+Kaffeesatz"

  font "YanoneKaffeesatz[wght].ttf"

  zap :not_required
end
