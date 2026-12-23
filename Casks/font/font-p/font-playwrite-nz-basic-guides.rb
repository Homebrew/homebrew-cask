cask "font-playwrite-nz-basic-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenzbasicguides/PlaywriteNZBasicGuides-Regular.ttf"
  name "Playwrite NZ Basic Guides"
  desc "School handwriting font with guides for New Zealand (basic)"
  homepage "https://fonts.google.com/specimen/Playwrite+NZ+Basic+Guides"

  font "PlaywriteNZBasicGuides-Regular.ttf"

  zap :not_required
end
