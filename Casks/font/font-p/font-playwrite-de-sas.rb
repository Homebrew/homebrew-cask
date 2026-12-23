cask "font-playwrite-de-sas" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedesas/PlaywriteDESAS%5Bwght%5D.ttf"
  name "Playwrite DE SAS"
  desc "School handwriting model for Germany (Schulausgangsschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+SAS"

  font "PlaywriteDESAS[wght].ttf"

  zap :not_required
end
