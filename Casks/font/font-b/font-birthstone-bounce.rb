cask "font-birthstone-bounce" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/birthstonebounce"
  name "Birthstone Bounce"
  desc "Script typeface with a bouncing baseline and swash endings"
  homepage "https://fonts.google.com/specimen/Birthstone+Bounce"

  font "BirthstoneBounce-Medium.ttf"
  font "BirthstoneBounce-Regular.ttf"

  zap :not_required
end
