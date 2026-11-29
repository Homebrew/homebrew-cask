cask "font-rubik-maze" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikmaze/RubikMaze-Regular.ttf"
  name "Rubik Maze"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Maze"

  font "RubikMaze-Regular.ttf"

  zap :not_required
end
