cask "font-arya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/arya"
  name "Arya"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Arya"

  font "Arya-Bold.ttf"
  font "Arya-Regular.ttf"

  zap :not_required
end
