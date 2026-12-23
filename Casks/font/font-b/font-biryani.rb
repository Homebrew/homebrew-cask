cask "font-biryani" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/biryani"
  name "Biryani"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Biryani"

  font "Biryani-Black.ttf"
  font "Biryani-Bold.ttf"
  font "Biryani-ExtraBold.ttf"
  font "Biryani-ExtraLight.ttf"
  font "Biryani-Light.ttf"
  font "Biryani-Regular.ttf"
  font "Biryani-SemiBold.ttf"

  zap :not_required
end
