cask "font-phetsarath" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/phetsarath"
  name "Phetsarath"
  desc "Rounded sans serif typeface for Lao"
  homepage "https://fonts.google.com/specimen/Phetsarath"

  font "Phetsarath-Bold.ttf"
  font "Phetsarath-Regular.ttf"

  zap :not_required
end
