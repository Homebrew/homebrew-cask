cask "font-mozilla-headline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mozillaheadline/MozillaHeadline%5Bwdth%2Cwght%5D.ttf"
  name "Mozilla Headline"
  desc "Grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Mozilla+Headline"

  font "MozillaHeadline[wdth,wght].ttf"

  zap :not_required
end
