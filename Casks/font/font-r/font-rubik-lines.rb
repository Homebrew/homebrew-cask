cask "font-rubik-lines" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubiklines/RubikLines-Regular.ttf"
  name "Rubik Lines"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Lines"

  font "RubikLines-Regular.ttf"

  zap :not_required
end
