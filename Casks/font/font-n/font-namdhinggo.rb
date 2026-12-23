cask "font-namdhinggo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/namdhinggo"
  name "Namdhinggo"
  desc "Venetian serif typeface for Limbu and Latin"
  homepage "https://fonts.google.com/specimen/Namdhinggo"

  font "Namdhinggo-Bold.ttf"
  font "Namdhinggo-ExtraBold.ttf"
  font "Namdhinggo-Medium.ttf"
  font "Namdhinggo-Regular.ttf"
  font "Namdhinggo-SemiBold.ttf"

  zap :not_required
end
