cask "font-damion" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/damion/Damion-Regular.ttf"
  name "Damion"
  desc "Handwritten typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Damion"

  font "Damion-Regular.ttf"

  zap :not_required
end
