cask "font-averia-serif-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/averiaseriflibre"
  name "Averia Serif Libre"
  desc "Display typeface by Dan Sayers"
  homepage "https://fonts.google.com/specimen/Averia+Serif+Libre"

  font "AveriaSerifLibre-Bold.ttf"
  font "AveriaSerifLibre-BoldItalic.ttf"
  font "AveriaSerifLibre-Italic.ttf"
  font "AveriaSerifLibre-Light.ttf"
  font "AveriaSerifLibre-LightItalic.ttf"
  font "AveriaSerifLibre-Regular.ttf"

  zap :not_required
end
