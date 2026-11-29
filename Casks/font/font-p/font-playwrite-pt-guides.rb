cask "font-playwrite-pt-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteptguides/PlaywritePTGuides-Regular.ttf"
  name "Playwrite PT Guides"
  desc "School handwriting font with guides for Portugal"
  homepage "https://fonts.google.com/specimen/Playwrite+PT+Guides"

  font "PlaywritePTGuides-Regular.ttf"

  zap :not_required
end
