cask "font-foldit" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/foldit/Foldit%5Bwght%5D.ttf"
  name "Foldit"
  desc "Colour display typeface with letterforms resembling folded strips"
  homepage "https://fonts.google.com/specimen/Foldit"

  font "Foldit[wght].ttf"

  zap :not_required
end
