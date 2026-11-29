cask "font-climate-crisis" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/climatecrisis/ClimateCrisis%5BYEAR%5D.ttf"
  name "Climate Crisis"
  desc "Geometric sans serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Climate+Crisis"

  font "ClimateCrisis[YEAR].ttf"

  zap :not_required
end
