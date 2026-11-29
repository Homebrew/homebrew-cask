cask "font-playwrite-za" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteza/PlaywriteZA%5Bwght%5D.ttf"
  name "Playwrite ZA"
  desc "School handwriting model for South Africa"
  homepage "https://fonts.google.com/specimen/Playwrite+ZA"

  font "PlaywriteZA[wght].ttf"

  zap :not_required
end
