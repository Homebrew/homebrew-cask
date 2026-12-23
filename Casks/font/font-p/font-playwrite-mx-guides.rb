cask "font-playwrite-mx-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritemxguides/PlaywriteMXGuides-Regular.ttf"
  name "Playwrite MX Guides"
  desc "School handwriting font with guides for Mexico"
  homepage "https://fonts.google.com/specimen/Playwrite+MX+Guides"

  font "PlaywriteMXGuides-Regular.ttf"

  zap :not_required
end
