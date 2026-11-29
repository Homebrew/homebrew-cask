cask "font-dr-sugiyama" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/drsugiyama/DrSugiyama-Regular.ttf"
  name "Dr Sugiyama"
  desc "Upright script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Dr+Sugiyama"

  font "DrSugiyama-Regular.ttf"

  zap :not_required
end
