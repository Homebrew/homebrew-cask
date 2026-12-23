cask "font-playwrite-de-grund" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedegrund/PlaywriteDEGrund%5Bwght%5D.ttf"
  name "Playwrite DE Grund"
  desc "School handwriting model for Germany (Grundschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+Grund"

  font "PlaywriteDEGrund[wght].ttf"

  zap :not_required
end
