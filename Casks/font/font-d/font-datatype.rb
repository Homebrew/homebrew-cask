cask "font-datatype" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/datatype/Datatype%5Bwdth%2Cwght%5D.ttf"
  name "Datatype"
  desc "Monospaced typeface by Frank Tisellano"
  homepage "https://fonts.google.com/specimen/Datatype"

  font "Datatype[wdth,wght].ttf"

  zap :not_required
end
