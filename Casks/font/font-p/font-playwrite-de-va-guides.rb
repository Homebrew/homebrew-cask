cask "font-playwrite-de-va-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedevaguides/PlaywriteDEVAGuides-Regular.ttf"
  name "Playwrite DE VA Guides"
  desc "School handwriting font with guides for Germany (Vereinfachte Ausgangsschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+VA+Guides"

  font "PlaywriteDEVAGuides-Regular.ttf"

  zap :not_required
end
