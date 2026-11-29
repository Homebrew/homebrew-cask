cask "font-playwrite-es" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritees/PlaywriteES%5Bwght%5D.ttf"
  name "Playwrite ES"
  desc "School handwriting model for Spain"
  homepage "https://fonts.google.com/specimen/Playwrite+ES"

  font "PlaywriteES[wght].ttf"

  zap :not_required
end
