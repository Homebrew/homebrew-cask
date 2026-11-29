cask "font-risque" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/risque/Risque-Regular.ttf"
  name "Risque"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Risque"

  font "Risque-Regular.ttf"

  zap :not_required
end
