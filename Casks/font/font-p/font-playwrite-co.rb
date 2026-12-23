cask "font-playwrite-co" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteco/PlaywriteCO%5Bwght%5D.ttf"
  name "Playwrite CO"
  desc "School handwriting model for Colombia"
  homepage "https://fonts.google.com/specimen/Playwrite+CO"

  font "PlaywriteCO[wght].ttf"

  zap :not_required
end
