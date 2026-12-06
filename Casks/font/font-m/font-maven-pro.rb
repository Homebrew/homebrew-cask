cask "font-maven-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mavenpro/MavenPro%5Bwght%5D.ttf"
  name "Maven Pro"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Maven+Pro"

  font "MavenPro[wght].ttf"

  zap :not_required
end
