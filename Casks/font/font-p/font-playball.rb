cask "font-playball" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playball/Playball-Regular.ttf"
  name "Playball"
  desc "Sports lettering typeface with sweeping baseball-style swashes"
  homepage "https://fonts.google.com/specimen/Playball"

  font "Playball-Regular.ttf"

  zap :not_required
end
