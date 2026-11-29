cask "font-noto-serif-toto" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoseriftoto/NotoSerifToto%5Bwght%5D.ttf"
  name "Noto Serif Toto"
  desc "Serif typeface for Toto"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Toto"

  font "NotoSerifToto[wght].ttf"

  zap :not_required
end
