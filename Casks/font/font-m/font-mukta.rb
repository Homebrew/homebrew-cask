cask "font-mukta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mukta"
  name "Mukta"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Mukta"

  font "Mukta-Bold.ttf"
  font "Mukta-ExtraBold.ttf"
  font "Mukta-ExtraLight.ttf"
  font "Mukta-Light.ttf"
  font "Mukta-Medium.ttf"
  font "Mukta-Regular.ttf"
  font "Mukta-SemiBold.ttf"

  zap :not_required
end
