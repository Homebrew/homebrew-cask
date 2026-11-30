cask "font-cherry-bomb-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cherrybombone/CherryBombOne-Regular.ttf"
  name "Cherry Bomb One"
  desc "Display typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Cherry+Bomb+One"

  font "CherryBombOne-Regular.ttf"

  zap :not_required
end
