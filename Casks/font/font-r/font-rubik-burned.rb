cask "font-rubik-burned" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikburned/RubikBurned-Regular.ttf"
  name "Rubik Burned"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Burned"

  font "RubikBurned-Regular.ttf"

  zap :not_required
end
