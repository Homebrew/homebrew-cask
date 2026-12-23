cask "font-black-and-white-picture" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/blackandwhitepicture/BlackAndWhitePicture-Regular.ttf"
  name "Black And White Picture"
  desc "Display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Black+And+White+Picture"

  font "BlackAndWhitePicture-Regular.ttf"

  zap :not_required
end
