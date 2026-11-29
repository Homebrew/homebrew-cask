cask "font-fuzzy-bubbles" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/fuzzybubbles"
  name "Fuzzy Bubbles"
  desc "Loosely drawn typeface inspired by children’s handwriting"
  homepage "https://fonts.google.com/specimen/Fuzzy+Bubbles"

  font "FuzzyBubbles-Bold.ttf"
  font "FuzzyBubbles-Regular.ttf"

  zap :not_required
end
