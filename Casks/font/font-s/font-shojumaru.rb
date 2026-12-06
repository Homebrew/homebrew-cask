cask "font-shojumaru" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shojumaru/Shojumaru-Regular.ttf"
  name "Shojumaru"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Shojumaru"

  font "Shojumaru-Regular.ttf"

  zap :not_required
end
