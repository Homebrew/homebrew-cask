cask "font-slabo-13px" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/slabo13px/Slabo13px-Regular.ttf"
  name "Slabo 13px"
  desc "Humanist slab serif typeface by John Hudson"
  homepage "https://fonts.google.com/specimen/Slabo+13px"

  font "Slabo13px-Regular.ttf"

  zap :not_required
end
