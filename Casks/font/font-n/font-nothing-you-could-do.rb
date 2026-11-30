cask "font-nothing-you-could-do" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nothingyoucoulddo/NothingYouCouldDo.ttf"
  name "Nothing You Could Do"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Nothing+You+Could+Do"

  font "NothingYouCouldDo.ttf"

  zap :not_required
end
