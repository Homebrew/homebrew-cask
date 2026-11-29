cask "font-noto-serif-dogra" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifdogra/NotoSerifDogra-Regular.ttf"
  name "Noto Serif Dogra"
  desc "Serif typeface for Dogra"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Dogra"

  font "NotoSerifDogra-Regular.ttf"

  zap :not_required
end
