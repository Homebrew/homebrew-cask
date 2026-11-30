cask "font-puritan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/puritan"
  name "Puritan"
  desc "Grotesque sans serif typeface by Ben Weiner"
  homepage "https://fonts.google.com/specimen/Puritan"

  font "Puritan-Bold.ttf"
  font "Puritan-BoldItalic.ttf"
  font "Puritan-Italic.ttf"
  font "Puritan-Regular.ttf"

  zap :not_required
end
