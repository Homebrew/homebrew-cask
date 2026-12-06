cask "font-trocchi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/trocchi/Trocchi-Regular.ttf"
  name "Trocchi"
  desc "Scotch Roman serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Trocchi"

  font "Trocchi-Regular.ttf"

  zap :not_required
end
