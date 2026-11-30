cask "font-port-lligat-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/portlligatslab/PortLligatSlab-Regular.ttf"
  name "Port Lligat Slab"
  desc "Venetian serif typeface by Tipo"
  homepage "https://fonts.google.com/specimen/Port+Lligat+Slab"

  font "PortLligatSlab-Regular.ttf"

  zap :not_required
end
