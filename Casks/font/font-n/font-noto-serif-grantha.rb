cask "font-noto-serif-grantha" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifgrantha/NotoSerifGrantha-Regular.ttf"
  name "Noto Serif Grantha"
  desc "Serif typeface for Grantha"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Grantha"

  font "NotoSerifGrantha-Regular.ttf"

  zap :not_required
end
