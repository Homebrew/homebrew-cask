cask "font-syne-tactile" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/synetactile/SyneTactile-Regular.ttf"
  name "Syne Tactile"
  desc "Distressed display typeface by Bonjour Monde and Lucas Descroix"
  homepage "https://fonts.google.com/specimen/Syne+Tactile"

  font "SyneTactile-Regular.ttf"

  zap :not_required
end
