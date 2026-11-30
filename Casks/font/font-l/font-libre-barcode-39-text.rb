cask "font-libre-barcode-39-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/librebarcode39text/LibreBarcode39Text-Regular.ttf"
  name "Libre Barcode 39 Text"
  desc "Barcode font for Code 39 with human-readable text"
  homepage "https://fonts.google.com/specimen/Libre+Barcode+39+Text"

  font "LibreBarcode39Text-Regular.ttf"

  zap :not_required
end
