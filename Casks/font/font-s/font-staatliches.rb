cask "font-staatliches" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/staatliches/Staatliches-Regular.ttf"
  name "Staatliches"
  desc "Grotesque sans serif display typeface by Brian LaRossa and Erica Carras"
  homepage "https://fonts.google.com/specimen/Staatliches"

  font "Staatliches-Regular.ttf"

  zap :not_required
end
