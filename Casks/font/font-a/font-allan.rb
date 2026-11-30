cask "font-allan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/allan"
  name "Allan"
  desc "Informal script display typeface by Anton Koovit"
  homepage "https://fonts.google.com/specimen/Allan"

  font "Allan-Bold.ttf"
  font "Allan-Regular.ttf"

  zap :not_required
end
