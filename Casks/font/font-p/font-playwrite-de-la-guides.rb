cask "font-playwrite-de-la-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedelaguides/PlaywriteDELAGuides-Regular.ttf"
  name "Playwrite DE LA Guides"
  desc "School handwriting font with guides for Germany (Lateinische Ausgangsschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+LA+Guides"

  font "PlaywriteDELAGuides-Regular.ttf"

  zap :not_required
end
