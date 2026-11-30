cask "font-stint-ultra-expanded" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stintultraexpanded/StintUltraExpanded-Regular.ttf"
  name "Stint Ultra Expanded"
  desc "Expanded geometric slab serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Stint+Ultra+Expanded"

  font "StintUltraExpanded-Regular.ttf"

  zap :not_required
end
