cask "font-encode-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/encodesans/EncodeSans%5Bwdth%2Cwght%5D.ttf"
  name "Encode Sans"
  desc "Humanist sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Encode+Sans"

  font "EncodeSans[wdth,wght].ttf"

  zap :not_required
end
