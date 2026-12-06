cask "font-annapurna-sil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/annapurnasil"
  name "Annapurna SIL"
  desc "Transitional serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Annapurna+SIL"

  font "AnnapurnaSIL-Bold.ttf"
  font "AnnapurnaSIL-Regular.ttf"

  zap :not_required
end
