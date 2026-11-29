cask "font-playwrite-pe-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritepeguides/PlaywritePEGuides-Regular.ttf"
  name "Playwrite PE Guides"
  desc "School handwriting font with guides for Peru"
  homepage "https://fonts.google.com/specimen/Playwrite+PE+Guides"

  font "PlaywritePEGuides-Regular.ttf"

  zap :not_required
end
