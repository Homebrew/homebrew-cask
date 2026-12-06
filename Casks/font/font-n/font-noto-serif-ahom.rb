cask "font-noto-serif-ahom" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifahom/NotoSerifAhom-Regular.ttf"
  name "Noto Serif Ahom"
  desc "Serif typeface for Ahom"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Ahom"

  font "NotoSerifAhom-Regular.ttf"

  zap :not_required
end
