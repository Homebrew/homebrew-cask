cask "font-rubik-doodle-triangles" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikdoodletriangles/RubikDoodleTriangles-Regular.ttf"
  name "Rubik Doodle Triangles"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Doodle+Triangles"

  font "RubikDoodleTriangles-Regular.ttf"

  zap :not_required
end
