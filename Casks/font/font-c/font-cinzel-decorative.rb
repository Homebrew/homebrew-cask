cask "font-cinzel-decorative" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cinzeldecorative"
  name "Cinzel Decorative"
  desc "Old-style serif display typeface by Natanael Gama"
  homepage "https://fonts.google.com/specimen/Cinzel+Decorative"

  font "CinzelDecorative-Black.ttf"
  font "CinzelDecorative-Bold.ttf"
  font "CinzelDecorative-Regular.ttf"

  zap :not_required
end
