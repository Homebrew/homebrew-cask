cask "font-m-plus-rounded-1c" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mplusrounded1c"
  name "M PLUS Rounded 1c"
  desc "Rounded sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/M+PLUS+Rounded+1c"

  font "MPLUSRounded1c-Black.ttf"
  font "MPLUSRounded1c-Bold.ttf"
  font "MPLUSRounded1c-ExtraBold.ttf"
  font "MPLUSRounded1c-Light.ttf"
  font "MPLUSRounded1c-Medium.ttf"
  font "MPLUSRounded1c-Regular.ttf"
  font "MPLUSRounded1c-Thin.ttf"

  zap :not_required
end
