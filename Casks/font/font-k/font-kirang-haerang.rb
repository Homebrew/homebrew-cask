cask "font-kirang-haerang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kiranghaerang/KirangHaerang-Regular.ttf"
  name "Kirang Haerang"
  desc "Display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Kirang+Haerang"

  font "KirangHaerang-Regular.ttf"

  zap :not_required
end
