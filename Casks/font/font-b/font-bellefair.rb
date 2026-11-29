cask "font-bellefair" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bellefair/Bellefair-Regular.ttf"
  name "Bellefair"
  desc "Old-style serif typeface by Nick Shinn and Liron Lavi Turkenic"
  homepage "https://fonts.google.com/specimen/Bellefair"

  font "Bellefair-Regular.ttf"

  zap :not_required
end
