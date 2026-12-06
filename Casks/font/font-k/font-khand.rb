cask "font-khand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/khand"
  name "Khand"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Khand"

  font "Khand-Bold.ttf"
  font "Khand-Light.ttf"
  font "Khand-Medium.ttf"
  font "Khand-Regular.ttf"
  font "Khand-SemiBold.ttf"

  zap :not_required
end
