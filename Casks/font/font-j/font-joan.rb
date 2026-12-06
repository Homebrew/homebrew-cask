cask "font-joan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/joan/Joan-Regular.ttf"
  name "Joan"
  desc "Venetian serif typeface by Paolo Biagini"
  homepage "https://fonts.google.com/specimen/Joan"

  font "Joan-Regular.ttf"

  zap :not_required
end
