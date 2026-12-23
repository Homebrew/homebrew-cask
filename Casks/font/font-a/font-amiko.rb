cask "font-amiko" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/amiko"
  name "Amiko"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Amiko"

  font "Amiko-Bold.ttf"
  font "Amiko-Regular.ttf"
  font "Amiko-SemiBold.ttf"

  zap :not_required
end
