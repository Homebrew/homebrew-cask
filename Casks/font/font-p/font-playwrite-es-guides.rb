cask "font-playwrite-es-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteesguides/PlaywriteESGuides-Regular.ttf"
  name "Playwrite ES Guides"
  desc "School handwriting font with guides for Spain"
  homepage "https://fonts.google.com/specimen/Playwrite+ES+Guides"

  font "PlaywriteESGuides-Regular.ttf"

  zap :not_required
end
