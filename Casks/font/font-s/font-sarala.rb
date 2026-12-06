cask "font-sarala" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sarala"
  name "Sarala"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Sarala"

  font "Sarala-Bold.ttf"
  font "Sarala-Regular.ttf"

  zap :not_required
end
