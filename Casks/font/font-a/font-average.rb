cask "font-average" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/average/Average-Regular.ttf"
  name "Average"
  desc "Transitional serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Average"

  font "Average-Regular.ttf"

  zap :not_required
end
