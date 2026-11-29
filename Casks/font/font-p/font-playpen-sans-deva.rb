cask "font-playpen-sans-deva" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playpensansdeva/PlaypenSansDeva%5Bwght%5D.ttf"
  name "Playpen Sans Deva"
  desc "Informal script typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Playpen+Sans+Deva"

  font "PlaypenSansDeva[wght].ttf"

  zap :not_required
end
