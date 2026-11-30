cask "font-old-standard-tt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/oldstandardtt"
  name "Old Standard TT"
  desc "Modern-face serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Old+Standard+TT"

  font "OldStandard-Bold.ttf"
  font "OldStandard-Italic.ttf"
  font "OldStandard-Regular.ttf"

  zap :not_required
end
