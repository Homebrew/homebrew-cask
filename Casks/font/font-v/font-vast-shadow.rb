cask "font-vast-shadow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vastshadow/VastShadow-Regular.ttf"
  name "Vast Shadow"
  desc "Slab serif typeface by Nicole Fally"
  homepage "https://fonts.google.com/specimen/Vast+Shadow"

  font "VastShadow-Regular.ttf"

  zap :not_required
end
