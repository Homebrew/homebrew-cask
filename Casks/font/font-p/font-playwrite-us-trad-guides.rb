cask "font-playwrite-us-trad-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteustradguides/PlaywriteUSTradGuides-Regular.ttf"
  name "Playwrite US Trad Guides"
  desc "School handwriting font with guides for the United States (traditional)"
  homepage "https://fonts.google.com/specimen/Playwrite+US+Trad+Guides"

  font "PlaywriteUSTradGuides-Regular.ttf"

  zap :not_required
end
