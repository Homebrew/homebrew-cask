cask "font-slabo-27px" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/slabo27px/Slabo27px-Regular.ttf"
  name "Slabo 27px"
  desc "Humanist slab serif typeface by John Hudson"
  homepage "https://fonts.google.com/specimen/Slabo+27px"

  font "Slabo27px-Regular.ttf"

  zap :not_required
end
