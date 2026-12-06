cask "font-libre-barcode-39-extended-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/librebarcode39extendedtext/LibreBarcode39ExtendedText-Regular.ttf"
  name "Libre Barcode 39 Extended Text"
  desc "Barcode font for Code 39 Extended with human-readable text"
  homepage "https://fonts.google.com/specimen/Libre+Barcode+39+Extended+Text"

  font "LibreBarcode39ExtendedText-Regular.ttf"

  zap :not_required
end
