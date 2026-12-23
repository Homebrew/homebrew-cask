cask "font-engagement" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/engagement/Engagement-Regular.ttf"
  name "Engagement"
  desc "Upright script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Engagement"

  font "Engagement-Regular.ttf"

  zap :not_required
end
