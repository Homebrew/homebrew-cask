cask "font-noto-serif-np-hmong" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifnphmong/NotoSerifNPHmong%5Bwght%5D.ttf"
  name "Noto Serif NP Hmong"
  desc "Serif typeface for Nyiakeng Puachue Hmong"
  homepage "https://fonts.google.com/specimen/Noto+Serif+NP+Hmong"

  font "NotoSerifNPHmong[wght].ttf"

  zap :not_required
end
