cask "font-dawning-of-a-new-day" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dawningofanewday/DawningofaNewDay.ttf"
  name "Dawning of a New Day"
  desc "Handwritten typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Dawning+of+a+New+Day"

  font "DawningofaNewDay.ttf"

  zap :not_required
end
