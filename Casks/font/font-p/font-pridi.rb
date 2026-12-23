cask "font-pridi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/pridi"
  name "Pridi"
  desc "Clarendon-style slab serif typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Pridi"

  font "Pridi-Bold.ttf"
  font "Pridi-ExtraLight.ttf"
  font "Pridi-Light.ttf"
  font "Pridi-Medium.ttf"
  font "Pridi-Regular.ttf"
  font "Pridi-SemiBold.ttf"

  zap :not_required
end
