cask "font-tajawal" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tajawal"
  name "Tajawal"
  desc "Humanist sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Tajawal"

  font "Tajawal-Black.ttf"
  font "Tajawal-Bold.ttf"
  font "Tajawal-ExtraBold.ttf"
  font "Tajawal-ExtraLight.ttf"
  font "Tajawal-Light.ttf"
  font "Tajawal-Medium.ttf"
  font "Tajawal-Regular.ttf"

  zap :not_required
end
