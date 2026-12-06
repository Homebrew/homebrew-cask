cask "font-port-lligat-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/portlligatsans/PortLligatSans-Regular.ttf"
  name "Port Lligat Sans"
  desc "Humanist sans serif typeface by Tipo"
  homepage "https://fonts.google.com/specimen/Port+Lligat+Sans"

  font "PortLligatSans-Regular.ttf"

  zap :not_required
end
