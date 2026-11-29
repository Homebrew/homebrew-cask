cask "font-cookie" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cookie/Cookie-Regular.ttf"
  name "Cookie"
  desc "Formal script typeface by Ania Kruk"
  homepage "https://fonts.google.com/specimen/Cookie"

  font "Cookie-Regular.ttf"

  zap :not_required
end
