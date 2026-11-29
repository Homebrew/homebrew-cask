cask "font-funnel-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/funneldisplay/FunnelDisplay%5Bwght%5D.ttf"
  name "Funnel Display"
  desc "Grotesque sans serif display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Funnel+Display"

  font "FunnelDisplay[wght].ttf"

  zap :not_required
end
