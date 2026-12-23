cask "font-edu-au-vic-wa-nt-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eduauvicwantguides/EduAUVICWANTGuides%5Bwght%5D.ttf"
  name "Edu AU VIC WA NT Guides"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+AU+VIC+WA+NT+Guides"

  font "EduAUVICWANTGuides[wght].ttf"

  zap :not_required
end
