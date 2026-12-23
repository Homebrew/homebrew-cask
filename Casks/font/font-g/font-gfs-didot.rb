cask "font-gfs-didot" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gfsdidot/GFSDidot-Regular.ttf"
  name "GFS Didot"
  desc "Didone serif typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/GFS+Didot"

  font "GFSDidot-Regular.ttf"

  zap :not_required
end
