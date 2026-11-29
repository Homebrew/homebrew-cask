cask "font-libre-barcode-128-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/librebarcode128text/LibreBarcode128Text-Regular.ttf"
  name "Libre Barcode 128 Text"
  desc "Barcode font for Code 128 with human-readable text"
  homepage "https://fonts.google.com/specimen/Libre+Barcode+128+Text"

  font "LibreBarcode128Text-Regular.ttf"

  zap :not_required
end
