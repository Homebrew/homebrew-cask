cask "font-averia-gruesa-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/averiagruesalibre/AveriaGruesaLibre-Regular.ttf"
  name "Averia Gruesa Libre"
  desc "Display typeface by Dan Sayers"
  homepage "https://fonts.google.com/specimen/Averia+Gruesa+Libre"

  font "AveriaGruesaLibre-Regular.ttf"

  zap :not_required
end
