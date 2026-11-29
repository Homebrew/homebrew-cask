cask "font-hind-mysuru" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hindmysuru"
  name "Hind Mysuru"
  desc "Humanist sans serif typeface for Kannada and Latin"
  homepage "https://fonts.google.com/specimen/Hind+Mysuru"

  font "HindMysuru-Bold.ttf"
  font "HindMysuru-Light.ttf"
  font "HindMysuru-Medium.ttf"
  font "HindMysuru-Regular.ttf"
  font "HindMysuru-SemiBold.ttf"

  zap :not_required
end
