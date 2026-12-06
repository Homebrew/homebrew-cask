cask "font-limelight" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/limelight/Limelight-Regular.ttf"
  name "Limelight"
  desc "Art Deco display typeface by Nicole Fally and Sorkin Type"
  homepage "https://fonts.google.com/specimen/Limelight"

  font "Limelight-Regular.ttf"

  zap :not_required
end
