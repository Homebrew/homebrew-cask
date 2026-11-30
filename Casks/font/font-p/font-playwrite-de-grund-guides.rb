cask "font-playwrite-de-grund-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedegrundguides/PlaywriteDEGrundGuides-Regular.ttf"
  name "Playwrite DE Grund Guides"
  desc "School handwriting font with guides for Germany (Grundschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+Grund+Guides"

  font "PlaywriteDEGrundGuides-Regular.ttf"

  zap :not_required
end
