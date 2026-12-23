cask "font-playwrite-pl-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteplguides/PlaywritePLGuides-Regular.ttf"
  name "Playwrite PL Guides"
  desc "School handwriting font with guides for Poland"
  homepage "https://fonts.google.com/specimen/Playwrite+PL+Guides"

  font "PlaywritePLGuides-Regular.ttf"

  zap :not_required
end
