cask "font-faculty-glyphic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/facultyglyphic/FacultyGlyphic-Regular.ttf"
  name "Faculty Glyphic"
  desc "Glyphic sans serif typeface by Koto Studio"
  homepage "https://fonts.google.com/specimen/Faculty+Glyphic"

  font "FacultyGlyphic-Regular.ttf"

  zap :not_required
end
