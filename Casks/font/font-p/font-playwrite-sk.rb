cask "font-playwrite-sk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritesk/PlaywriteSK%5Bwght%5D.ttf"
  name "Playwrite SK"
  desc "School handwriting model for Slovakia"
  homepage "https://fonts.google.com/specimen/Playwrite+SK"

  font "PlaywriteSK[wght].ttf"

  zap :not_required
end
