cask "font-croissant-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/croissantone/CroissantOne-Regular.ttf"
  name "Croissant One"
  desc "Upright script display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Croissant+One"

  font "CroissantOne-Regular.ttf"

  zap :not_required
end
