cask "font-playwrite-ng-modern-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritengmodernguides/PlaywriteNGModernGuides-Regular.ttf"
  name "Playwrite NG Modern Guides"
  desc "School handwriting font with guides for Nigeria (modern)"
  homepage "https://fonts.google.com/specimen/Playwrite+NG+Modern+Guides"

  font "PlaywriteNGModernGuides-Regular.ttf"

  zap :not_required
end
