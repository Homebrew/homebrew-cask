cask "font-playwrite-nz-basic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenzbasic/PlaywriteNZBasic%5Bwght%5D.ttf"
  name "Playwrite NZ Basic"
  desc "School handwriting model for New Zealand (basic)"
  homepage "https://fonts.google.com/specimen/Playwrite+NZ+Basic"

  font "PlaywriteNZBasic[wght].ttf"

  zap :not_required
end
