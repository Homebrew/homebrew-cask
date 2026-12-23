cask "font-fascinate" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fascinate/Fascinate-Regular.ttf"
  name "Fascinate"
  desc "Art Deco display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Fascinate"

  font "Fascinate-Regular.ttf"

  zap :not_required
end
