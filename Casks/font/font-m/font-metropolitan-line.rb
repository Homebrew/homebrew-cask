cask "font-metropolitan-line" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/metropolitanline/MetropolitanLine-Regular.ttf"
  name "Metropolitan Line"
  desc "Sans serif typeface"
  homepage "https://github.com/googlefonts/metropolitan-line"

  font "MetropolitanLine-Regular.ttf"

  zap :not_required
end
