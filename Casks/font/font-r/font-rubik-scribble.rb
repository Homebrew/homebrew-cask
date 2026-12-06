cask "font-rubik-scribble" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikscribble/RubikScribble-Regular.ttf"
  name "Rubik Scribble"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Scribble"

  font "RubikScribble-Regular.ttf"

  zap :not_required
end
