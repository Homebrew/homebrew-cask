cask "font-hind-kochi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hindkochi"
  name "Hind Kochi"
  desc "Sans serif text typeface for Malayalam and Latin"
  homepage "https://fonts.google.com/specimen/Hind"

  font "HindKochi-Bold.ttf"
  font "HindKochi-Light.ttf"
  font "HindKochi-Medium.ttf"
  font "HindKochi-Regular.ttf"
  font "HindKochi-SemiBold.ttf"

  zap :not_required
end
