cask "font-playwrite-nl-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenlguides/PlaywriteNLGuides-Regular.ttf"
  name "Playwrite NL Guides"
  desc "School handwriting font with guides for the Netherlands"
  homepage "https://fonts.google.com/specimen/Playwrite+NL+Guides"

  font "PlaywriteNLGuides-Regular.ttf"

  zap :not_required
end
