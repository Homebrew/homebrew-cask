cask "font-encode-sans-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/encodesanssc/EncodeSansSC%5Bwdth%2Cwght%5D.ttf"
  name "Encode Sans SC"
  desc "Humanist sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Encode+Sans+SC"

  font "EncodeSansSC[wdth,wght].ttf"

  zap :not_required
end
