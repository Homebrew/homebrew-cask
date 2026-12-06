cask "font-spirax" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/spirax/Spirax-Regular.ttf"
  name "Spirax"
  desc "Display typeface by Brenda Gallo"
  homepage "https://fonts.google.com/specimen/Spirax"

  font "Spirax-Regular.ttf"

  zap :not_required
end
