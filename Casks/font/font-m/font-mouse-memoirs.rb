cask "font-mouse-memoirs" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mousememoirs/MouseMemoirs-Regular.ttf"
  name "Mouse Memoirs"
  desc "Glyphic sans serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Mouse+Memoirs"

  font "MouseMemoirs-Regular.ttf"

  zap :not_required
end
