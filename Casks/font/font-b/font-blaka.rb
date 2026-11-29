cask "font-blaka" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/blaka/Blaka-Regular.ttf"
  name "Blaka"
  desc "Display typeface combining Latin blackletter and Arabic Kufic forms"
  homepage "https://fonts.google.com/specimen/Blaka"

  font "Blaka-Regular.ttf"

  zap :not_required
end
