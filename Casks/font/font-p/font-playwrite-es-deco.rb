cask "font-playwrite-es-deco" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteesdeco/PlaywriteESDeco%5Bwght%5D.ttf"
  name "Playwrite ES Deco"
  desc "School handwriting model for Spain (decorative)"
  homepage "https://fonts.google.com/specimen/Playwrite+ES+Deco"

  font "PlaywriteESDeco[wght].ttf"

  zap :not_required
end
