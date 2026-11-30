cask "font-bricolage-grotesque" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bricolagegrotesque/BricolageGrotesque%5Bopsz%2Cwdth%2Cwght%5D.ttf"
  name "Bricolage Grotesque"
  desc "Neo-grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Bricolage+Grotesque"

  font "BricolageGrotesque[opsz,wdth,wght].ttf"

  zap :not_required
end
