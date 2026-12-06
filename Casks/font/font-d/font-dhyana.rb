cask "font-dhyana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/dhyana"
  name "Dhyana"
  desc "Typeface for Lao and Latin text"
  homepage "https://fonts.google.com/earlyaccess"

  font "Dhyana-Bold.ttf"
  font "Dhyana-Regular.ttf"

  zap :not_required
end
