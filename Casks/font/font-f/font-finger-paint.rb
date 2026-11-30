cask "font-finger-paint" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fingerpaint/FingerPaint-Regular.ttf"
  name "Finger Paint"
  desc "Display typeface by Carrois Apostrophe"
  homepage "https://fonts.google.com/specimen/Finger+Paint"

  font "FingerPaint-Regular.ttf"

  zap :not_required
end
