cask "font-monoton" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/monoton/Monoton-Regular.ttf"
  name "Monoton"
  desc "Inline display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Monoton"

  font "Monoton-Regular.ttf"

  zap :not_required
end
