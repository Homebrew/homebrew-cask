cask "font-libre-barcode-ean13-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/librebarcodeean13text/LibreBarcodeEAN13Text-Regular.ttf"
  name "Libre Barcode EAN13 Text"
  desc "Barcode font for EAN-13 with human-readable text"
  homepage "https://fonts.google.com/specimen/Libre+Barcode+EAN13+Text"

  font "LibreBarcodeEAN13Text-Regular.ttf"

  zap :not_required
end
