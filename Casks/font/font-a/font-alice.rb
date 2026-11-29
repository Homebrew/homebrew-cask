cask "font-alice" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alice/Alice-Regular.ttf"
  name "Alice"
  desc "Old-style serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Alice"

  font "Alice-Regular.ttf"

  zap :not_required
end
