cask "font-wittgenstein" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/wittgenstein"
  name "Wittgenstein"
  desc "Transitional serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Wittgenstein"

  font "Wittgenstein-Italic[wght].ttf"
  font "Wittgenstein[wght].ttf"

  zap :not_required
end
