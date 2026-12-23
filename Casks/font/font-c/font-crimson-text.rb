cask "font-crimson-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/crimsontext"
  name "Crimson Text"
  desc "Old-style serif typeface by Sebastian Kosch"
  homepage "https://fonts.google.com/specimen/Crimson+Text"

  font "CrimsonText-Bold.ttf"
  font "CrimsonText-BoldItalic.ttf"
  font "CrimsonText-Italic.ttf"
  font "CrimsonText-Regular.ttf"
  font "CrimsonText-SemiBold.ttf"
  font "CrimsonText-SemiBoldItalic.ttf"

  zap :not_required
end
