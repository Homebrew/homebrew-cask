cask "font-playwrite-sk-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteskguides/PlaywriteSKGuides-Regular.ttf"
  name "Playwrite SK Guides"
  desc "School handwriting font with guides for Slovakia"
  homepage "https://fonts.google.com/specimen/Playwrite+SK+Guides"

  font "PlaywriteSKGuides-Regular.ttf"

  zap :not_required
end
