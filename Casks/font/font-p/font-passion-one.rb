cask "font-passion-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/passionone"
  name "Passion One"
  desc "Humanist sans serif display typeface by Fontstage"
  homepage "https://fonts.google.com/specimen/Passion+One"

  font "PassionOne-Black.ttf"
  font "PassionOne-Bold.ttf"
  font "PassionOne-Regular.ttf"

  zap :not_required
end
