cask "font-playwrite-it-moderna-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteitmodernaguides/PlaywriteITModernaGuides-Regular.ttf"
  name "Playwrite IT Moderna Guides"
  desc "School handwriting font with guides for Italy (modern)"
  homepage "https://fonts.google.com/specimen/Playwrite+IT+Moderna+Guides"

  font "PlaywriteITModernaGuides-Regular.ttf"

  zap :not_required
end
