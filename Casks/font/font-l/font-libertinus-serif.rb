cask "font-libertinus-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/libertinusserif"
  name "Libertinus Serif"
  desc "Transitional serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Libertinus+Serif"

  font "LibertinusSerif-Bold.ttf"
  font "LibertinusSerif-BoldItalic.ttf"
  font "LibertinusSerif-Italic.ttf"
  font "LibertinusSerif-Regular.ttf"
  font "LibertinusSerif-SemiBold.ttf"
  font "LibertinusSerif-SemiBoldItalic.ttf"

  zap :not_required
end
