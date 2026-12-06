cask "font-playwrite-au-tas-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteautasguides/PlaywriteAUTASGuides-Regular.ttf"
  name "Playwrite AU TAS Guides"
  desc "School handwriting font with guides for Tasmania"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+TAS+Guides"

  font "PlaywriteAUTASGuides-Regular.ttf"

  zap :not_required
end
