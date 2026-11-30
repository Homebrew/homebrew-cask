cask "font-abhaya-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/abhayalibre"
  name "Abhaya Libre"
  desc "Modern-face serif typeface for Sinhala and Latin"
  homepage "https://fonts.google.com/specimen/Abhaya+Libre"

  font "AbhayaLibre-Bold.ttf"
  font "AbhayaLibre-ExtraBold.ttf"
  font "AbhayaLibre-Medium.ttf"
  font "AbhayaLibre-Regular.ttf"
  font "AbhayaLibre-SemiBold.ttf"

  zap :not_required
end
