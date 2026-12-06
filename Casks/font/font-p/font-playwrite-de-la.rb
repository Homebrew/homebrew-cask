cask "font-playwrite-de-la" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedela/PlaywriteDELA%5Bwght%5D.ttf"
  name "Playwrite DE LA"
  desc "School handwriting model for Germany (Lateinische Ausgangsschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+LA"

  font "PlaywriteDELA[wght].ttf"

  zap :not_required
end
