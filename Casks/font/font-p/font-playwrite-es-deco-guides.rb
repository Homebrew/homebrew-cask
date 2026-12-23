cask "font-playwrite-es-deco-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteesdecoguides/PlaywriteESDecoGuides-Regular.ttf"
  name "Playwrite ES Deco Guides"
  desc "School handwriting font with guides for Spain (decorative)"
  homepage "https://fonts.google.com/specimen/Playwrite+ES+Deco+Guides"

  font "PlaywriteESDecoGuides-Regular.ttf"

  zap :not_required
end
