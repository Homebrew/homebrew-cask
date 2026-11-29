cask "font-just-me-again-down-here" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/justmeagaindownhere/JustMeAgainDownHere.ttf"
  name "Just Me Again Down Here"
  desc "Upright script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Just+Me+Again+Down+Here"

  font "JustMeAgainDownHere.ttf"

  zap :not_required
end
