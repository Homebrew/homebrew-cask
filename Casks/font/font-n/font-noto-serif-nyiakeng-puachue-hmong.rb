cask "font-noto-serif-nyiakeng-puachue-hmong" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifnyiakengpuachuehmong/NotoSerifNyiakengPuachueHmong%5Bwght%5D.ttf"
  name "Noto Serif Nyiakeng Puachue Hmong"
  desc "Serif typeface for Nyiakeng Puachue Hmong"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Nyiakeng+Puachue+Hmong"

  font "NotoSerifNyiakengPuachueHmong[wght].ttf"

  zap :not_required
end
