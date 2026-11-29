cask "font-chewy" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/chewy/Chewy-Regular.ttf"
  name "Chewy"
  desc "Display font"
  homepage "https://fonts.google.com/specimen/Chewy"

  font "Chewy-Regular.ttf"

  zap :not_required
end
