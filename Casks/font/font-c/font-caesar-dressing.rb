cask "font-caesar-dressing" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/caesardressing/CaesarDressing-Regular.ttf"
  name "Caesar Dressing"
  desc "Display typeface by Open Window"
  homepage "https://fonts.google.com/specimen/Caesar+Dressing"

  font "CaesarDressing-Regular.ttf"

  zap :not_required
end
