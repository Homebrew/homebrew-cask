cask "font-playwrite-cz" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritecz/PlaywriteCZ%5Bwght%5D.ttf"
  name "Playwrite CZ"
  desc "School handwriting model for Czechia"
  homepage "https://fonts.google.com/specimen/Playwrite+CZ"

  font "PlaywriteCZ[wght].ttf"

  zap :not_required
end
