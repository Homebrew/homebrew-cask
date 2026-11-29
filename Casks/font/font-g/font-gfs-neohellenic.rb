cask "font-gfs-neohellenic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gfsneohellenic"
  name "GFS Neohellenic"
  desc "Humanist sans serif typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/GFS+Neohellenic"

  font "GFSNeohellenic.ttf"
  font "GFSNeohellenicBold.ttf"
  font "GFSNeohellenicBoldItalic.ttf"
  font "GFSNeohellenicItalic.ttf"

  zap :not_required
end
