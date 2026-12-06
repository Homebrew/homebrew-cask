cask "font-ruge-boogie" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rugeboogie/RugeBoogie-Regular.ttf"
  name "Ruge Boogie"
  desc "Informal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Ruge+Boogie"

  font "RugeBoogie-Regular.ttf"

  zap :not_required
end
