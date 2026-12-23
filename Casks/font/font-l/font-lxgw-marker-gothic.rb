cask "font-lxgw-marker-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lxgwmarkergothic/LXGWMarkerGothic-Regular.ttf"
  name "LXGW Marker Gothic"
  desc "Geometric sans serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/LXGW+Marker+Gothic"

  font "LXGWMarkerGothic-Regular.ttf"

  zap :not_required
end
