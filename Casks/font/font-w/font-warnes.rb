cask "font-warnes" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/warnes/Warnes-Regular.ttf"
  name "Warnes"
  desc "Handwritten display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Warnes"

  font "Warnes-Regular.ttf"

  zap :not_required
end
