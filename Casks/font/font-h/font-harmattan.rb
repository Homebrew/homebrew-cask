cask "font-harmattan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/harmattan"
  name "Harmattan"
  desc "Grotesque sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Harmattan"

  font "Harmattan-Bold.ttf"
  font "Harmattan-Medium.ttf"
  font "Harmattan-Regular.ttf"
  font "Harmattan-SemiBold.ttf"

  zap :not_required
end
