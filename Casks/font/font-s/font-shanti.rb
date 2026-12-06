cask "font-shanti" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shanti/Shanti-Regular.ttf"
  name "Shanti"
  desc "Humanist sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Shanti"

  font "Shanti-Regular.ttf"

  zap :not_required
end
