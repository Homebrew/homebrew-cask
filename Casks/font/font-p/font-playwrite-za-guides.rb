cask "font-playwrite-za-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritezaguides/PlaywriteZAGuides-Regular.ttf"
  name "Playwrite ZA Guides"
  desc "School handwriting font with guides for South Africa"
  homepage "https://fonts.google.com/specimen/Playwrite+ZA+Guides"

  font "PlaywriteZAGuides-Regular.ttf"

  zap :not_required
end
