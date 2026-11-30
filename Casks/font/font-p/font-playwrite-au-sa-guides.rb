cask "font-playwrite-au-sa-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteausaguides/PlaywriteAUSAGuides-Regular.ttf"
  name "Playwrite AU SA Guides"
  desc "School handwriting font with guides for South Australia"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+SA+Guides"

  font "PlaywriteAUSAGuides-Regular.ttf"

  zap :not_required
end
