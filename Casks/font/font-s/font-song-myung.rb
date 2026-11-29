cask "font-song-myung" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/songmyung/SongMyung-Regular.ttf"
  name "Song Myung"
  desc "Transitional serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Song+Myung"

  font "SongMyung-Regular.ttf"

  zap :not_required
end
