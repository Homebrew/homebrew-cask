cask "font-waiting-for-the-sunrise" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/waitingforthesunrise/WaitingfortheSunrise.ttf"
  name "Waiting for the Sunrise"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Waiting+for+the+Sunrise"

  font "WaitingfortheSunrise.ttf"

  zap :not_required
end
