cask "font-playwrite-us-trad" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteustrad/PlaywriteUSTrad%5Bwght%5D.ttf"
  name "Playwrite US Trad"
  desc "School handwriting model for the United States (traditional)"
  homepage "https://fonts.google.com/specimen/Playwrite+US+Trad"

  font "PlaywriteUSTrad[wght].ttf"

  zap :not_required
end
