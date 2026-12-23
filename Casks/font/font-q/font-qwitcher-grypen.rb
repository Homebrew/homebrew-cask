cask "font-qwitcher-grypen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/qwitchergrypen"
  name "Qwitcher Grypen"
  desc "Brush script inspired by the strokes of an architectural ruling pen"
  homepage "https://fonts.google.com/specimen/Qwitcher+Grypen"

  font "QwitcherGrypen-Bold.ttf"
  font "QwitcherGrypen-Regular.ttf"

  zap :not_required
end
