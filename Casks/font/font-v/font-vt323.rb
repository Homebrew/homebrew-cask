cask "font-vt323" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vt323/VT323-Regular.ttf"
  name "VT323"
  desc "Monospaced pixel typeface by Peter Hull"
  homepage "https://fonts.google.com/specimen/VT323"

  font "VT323-Regular.ttf"

  zap :not_required
end
