cask "font-windsong" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/windsong"
  name "WindSong"
  desc "Elongated script typeface with alternate letterforms"
  homepage "https://fonts.google.com/specimen/WindSong"

  font "WindSong-Medium.ttf"
  font "WindSong-Regular.ttf"

  zap :not_required
end
