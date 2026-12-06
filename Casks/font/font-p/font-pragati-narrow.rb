cask "font-pragati-narrow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/pragatinarrow"
  name "Pragati Narrow"
  desc "Narrow grotesque sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Pragati+Narrow"

  font "PragatiNarrow-Bold.ttf"
  font "PragatiNarrow-Regular.ttf"

  zap :not_required
end
