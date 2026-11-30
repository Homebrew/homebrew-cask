cask "font-alien-block" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alienblock/AlienBlock-Regular.ttf"
  name "Alien Block"
  desc "Display typeface by Kensuke Uchida"
  homepage "https://fonts.google.com/specimen/Alien+Block"

  font "AlienBlock-Regular.ttf"

  zap :not_required
end
