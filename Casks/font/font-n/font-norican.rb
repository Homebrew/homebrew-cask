cask "font-norican" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/norican/Norican-Regular.ttf"
  name "Norican"
  desc "Formal script typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Norican"

  font "Norican-Regular.ttf"

  zap :not_required
end
