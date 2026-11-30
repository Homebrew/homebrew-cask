cask "font-libre-barcode-39-extended" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/librebarcode39extended/LibreBarcode39Extended-Regular.ttf"
  name "Libre Barcode 39 Extended"
  desc "Barcode font for Code 39 Extended"
  homepage "https://fonts.google.com/specimen/Libre+Barcode+39+Extended"

  font "LibreBarcode39Extended-Regular.ttf"

  zap :not_required
end
