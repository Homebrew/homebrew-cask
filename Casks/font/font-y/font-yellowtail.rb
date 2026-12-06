cask "font-yellowtail" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/yellowtail/Yellowtail-Regular.ttf"
  name "Yellowtail"
  desc "Handwritten typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Yellowtail"

  font "Yellowtail-Regular.ttf"

  zap :not_required
end
