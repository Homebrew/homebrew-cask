cask "font-titan-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/titanone/TitanOne-Regular.ttf"
  name "Titan One"
  desc "Humanist sans serif display typeface by Rodrigo Fuenzalida"
  homepage "https://fonts.google.com/specimen/Titan+One"

  font "TitanOne-Regular.ttf"

  zap :not_required
end
