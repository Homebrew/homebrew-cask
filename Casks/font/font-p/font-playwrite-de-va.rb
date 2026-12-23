cask "font-playwrite-de-va" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedeva/PlaywriteDEVA%5Bwght%5D.ttf"
  name "Playwrite DE VA"
  desc "School handwriting model for Germany (Vereinfachte Ausgangsschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+VA"

  font "PlaywriteDEVA[wght].ttf"

  zap :not_required
end
