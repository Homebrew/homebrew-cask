cask "font-kurale" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kurale/Kurale-Regular.ttf"
  name "Kurale"
  desc "Old-style serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Kurale"

  font "Kurale-Regular.ttf"

  zap :not_required
end
