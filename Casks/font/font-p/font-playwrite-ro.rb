cask "font-playwrite-ro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritero/PlaywriteRO%5Bwght%5D.ttf"
  name "Playwrite RO"
  desc "School handwriting model for Romania"
  homepage "https://fonts.google.com/specimen/Playwrite+RO"

  font "PlaywriteRO[wght].ttf"

  zap :not_required
end
