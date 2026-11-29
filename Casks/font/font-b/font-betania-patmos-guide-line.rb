cask "font-betania-patmos-guide-line" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/betaniapatmosguideline/BetaniaPatmosGuideLine-Regular.ttf"
  name "Betania Patmos Guide Line"
  desc "Classroom handwriting font with practice guidelines"
  homepage "https://github.com/huertatipografica/betania-patmos"

  font "BetaniaPatmosGuideLine-Regular.ttf"

  zap :not_required
end
