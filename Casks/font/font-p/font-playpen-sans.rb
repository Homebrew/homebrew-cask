cask "font-playpen-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playpensans/PlaypenSans%5Bwght%5D.ttf"
  name "Playpen Sans"
  desc "Informal script typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Playpen+Sans"

  font "PlaypenSans[wght].ttf"

  zap :not_required
end
