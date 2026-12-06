cask "font-playwrite-it-trad-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteittradguides/PlaywriteITTradGuides-Regular.ttf"
  name "Playwrite IT Trad Guides"
  desc "School handwriting font with guides for Italy (traditional)"
  homepage "https://fonts.google.com/specimen/Playwrite+IT+Trad+Guides"

  font "PlaywriteITTradGuides-Regular.ttf"

  zap :not_required
end
