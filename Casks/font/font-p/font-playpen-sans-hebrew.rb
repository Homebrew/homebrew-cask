cask "font-playpen-sans-hebrew" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playpensanshebrew/PlaypenSansHebrew%5Bwght%5D.ttf"
  name "Playpen Sans Hebrew"
  desc "Informal script typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Playpen+Sans+Hebrew"

  font "PlaypenSansHebrew[wght].ttf"

  zap :not_required
end
