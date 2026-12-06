cask "font-mr-dafoe" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mrdafoe/MrDafoe-Regular.ttf"
  name "Mr Dafoe"
  desc "Brush script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Mr+Dafoe"

  font "MrDafoe-Regular.ttf"

  zap :not_required
end
