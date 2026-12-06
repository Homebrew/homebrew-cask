cask "font-mukta-vaani" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/muktavaani"
  name "Mukta Vaani"
  desc "Humanist sans serif typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Mukta+Vaani"

  font "MuktaVaani-Bold.ttf"
  font "MuktaVaani-ExtraBold.ttf"
  font "MuktaVaani-ExtraLight.ttf"
  font "MuktaVaani-Light.ttf"
  font "MuktaVaani-Medium.ttf"
  font "MuktaVaani-Regular.ttf"
  font "MuktaVaani-SemiBold.ttf"

  zap :not_required
end
