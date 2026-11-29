cask "font-anton" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anton/Anton-Regular.ttf"
  name "Anton"
  desc "Neo-grotesque sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Anton"

  font "Anton-Regular.ttf"

  zap :not_required
end
