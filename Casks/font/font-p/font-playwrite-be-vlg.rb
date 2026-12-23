cask "font-playwrite-be-vlg" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritebevlg/PlaywriteBEVLG%5Bwght%5D.ttf"
  name "Playwrite BE VLG"
  desc "School handwriting model for Flanders"
  homepage "https://fonts.google.com/specimen/Playwrite+BE+VLG"

  font "PlaywriteBEVLG[wght].ttf"

  zap :not_required
end
