cask "font-averia-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/averialibre"
  name "Averia Libre"
  desc "Rounded sans serif display typeface by Dan Sayers"
  homepage "https://fonts.google.com/specimen/Averia+Libre"

  font "AveriaLibre-Bold.ttf"
  font "AveriaLibre-BoldItalic.ttf"
  font "AveriaLibre-Italic.ttf"
  font "AveriaLibre-Light.ttf"
  font "AveriaLibre-LightItalic.ttf"
  font "AveriaLibre-Regular.ttf"

  zap :not_required
end
