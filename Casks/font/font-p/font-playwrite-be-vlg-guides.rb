cask "font-playwrite-be-vlg-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritebevlgguides/PlaywriteBEVLGGuides-Regular.ttf"
  name "Playwrite BE VLG Guides"
  desc "School handwriting font with guides for Flanders"
  homepage "https://fonts.google.com/specimen/Playwrite+BE+VLG+Guides"

  font "PlaywriteBEVLGGuides-Regular.ttf"

  zap :not_required
end
