cask "font-darker-grotesque" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/darkergrotesque/DarkerGrotesque%5Bwght%5D.ttf"
  name "Darker Grotesque"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Darker+Grotesque"

  font "DarkerGrotesque[wght].ttf"

  zap :not_required
end
