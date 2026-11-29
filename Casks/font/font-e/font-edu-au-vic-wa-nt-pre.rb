cask "font-edu-au-vic-wa-nt-pre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eduauvicwantpre/EduAUVICWANTPre%5Bwght%5D.ttf"
  name "Edu AU VIC WA NT Pre"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+AU+VIC+WA+NT+Pre"

  font "EduAUVICWANTPre[wght].ttf"

  zap :not_required
end
