cask "font-inknut-antiqua" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/inknutantiqua"
  name "Inknut Antiqua"
  desc "Venetian serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Inknut+Antiqua"

  font "InknutAntiqua-Black.ttf"
  font "InknutAntiqua-Bold.ttf"
  font "InknutAntiqua-ExtraBold.ttf"
  font "InknutAntiqua-Light.ttf"
  font "InknutAntiqua-Medium.ttf"
  font "InknutAntiqua-Regular.ttf"
  font "InknutAntiqua-SemiBold.ttf"

  zap :not_required
end
