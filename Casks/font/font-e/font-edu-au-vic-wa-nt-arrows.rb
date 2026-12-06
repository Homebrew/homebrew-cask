cask "font-edu-au-vic-wa-nt-arrows" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eduauvicwantarrows/EduAUVICWANTArrows%5Bwght%5D.ttf"
  name "Edu AU VIC WA NT Arrows"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+AU+VIC+WA+NT+Arrows"

  font "EduAUVICWANTArrows[wght].ttf"

  zap :not_required
end
