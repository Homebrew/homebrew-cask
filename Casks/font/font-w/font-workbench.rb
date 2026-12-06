cask "font-workbench" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/workbench/Workbench%5BBLED%2CSCAN%5D.ttf"
  name "Workbench"
  desc "Monospaced pixel typeface by Jens Kutílek"
  homepage "https://fonts.google.com/specimen/Workbench"

  font "Workbench[BLED,SCAN].ttf"

  zap :not_required
end
