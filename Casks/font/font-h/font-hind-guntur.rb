cask "font-hind-guntur" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hindguntur"
  name "Hind Guntur"
  desc "Humanist sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Hind+Guntur"

  font "HindGuntur-Bold.ttf"
  font "HindGuntur-Light.ttf"
  font "HindGuntur-Medium.ttf"
  font "HindGuntur-Regular.ttf"
  font "HindGuntur-SemiBold.ttf"

  zap :not_required
end
