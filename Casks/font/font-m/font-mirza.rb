cask "font-mirza" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mirza"
  name "Mirza"
  desc "Serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Mirza"

  font "Mirza-Bold.ttf"
  font "Mirza-Medium.ttf"
  font "Mirza-Regular.ttf"
  font "Mirza-SemiBold.ttf"

  zap :not_required
end
