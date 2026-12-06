cask "font-rubik-storm" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikstorm/RubikStorm-Regular.ttf"
  name "Rubik Storm"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Storm"

  font "RubikStorm-Regular.ttf"

  zap :not_required
end
