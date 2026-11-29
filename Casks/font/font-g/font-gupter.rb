cask "font-gupter" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gupter"
  name "Gupter"
  desc "Transitional serif typeface by Octavio Pardo"
  homepage "https://fonts.google.com/specimen/Gupter"

  font "Gupter-Bold.ttf"
  font "Gupter-Medium.ttf"
  font "Gupter-Regular.ttf"

  zap :not_required
end
