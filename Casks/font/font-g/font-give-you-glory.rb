cask "font-give-you-glory" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/giveyouglory/GiveYouGlory.ttf"
  name "Give You Glory"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Give+You+Glory"

  font "GiveYouGlory.ttf"

  zap :not_required
end
