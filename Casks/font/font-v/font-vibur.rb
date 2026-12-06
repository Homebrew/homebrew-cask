cask "font-vibur" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vibur/Vibur-Regular.ttf"
  name "Vibur"
  desc "Handwritten typeface by Johan Kallas"
  homepage "https://fonts.google.com/specimen/Vibur"

  font "Vibur-Regular.ttf"

  zap :not_required
end
