cask "font-playwrite-hr-lijeva" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritehrlijeva/PlaywriteHRLijeva%5Bwght%5D.ttf"
  name "Playwrite HR Lijeva"
  desc "School handwriting model for Croatia (left-handed)"
  homepage "https://fonts.google.com/specimen/Playwrite+HR+Lijeva"

  font "PlaywriteHRLijeva[wght].ttf"

  zap :not_required
end
