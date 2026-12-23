cask "font-adlam-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/adlamdisplay/ADLaMDisplay-Regular.ttf"
  name "ADLaM Display"
  desc "Humanist sans serif display typeface for Adlam and Latin"
  homepage "https://fonts.google.com/specimen/ADLaM+Display"

  font "ADLaMDisplay-Regular.ttf"

  zap :not_required
end
