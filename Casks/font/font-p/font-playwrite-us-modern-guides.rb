cask "font-playwrite-us-modern-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteusmodernguides/PlaywriteUSModernGuides-Regular.ttf"
  name "Playwrite US Modern Guides"
  desc "School handwriting font with guides for the United States (modern)"
  homepage "https://fonts.google.com/specimen/Playwrite+US+Modern+Guides"

  font "PlaywriteUSModernGuides-Regular.ttf"

  zap :not_required
end
