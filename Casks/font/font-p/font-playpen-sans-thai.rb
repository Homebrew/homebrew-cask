cask "font-playpen-sans-thai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playpensansthai/PlaypenSansThai%5Bwght%5D.ttf"
  name "Playpen Sans Thai"
  desc "Informal script typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Playpen+Sans+Thai"

  font "PlaypenSansThai[wght].ttf"

  zap :not_required
end
