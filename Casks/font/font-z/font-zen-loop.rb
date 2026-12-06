cask "font-zen-loop" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zenloop"
  name "Zen Loop"
  desc "Rounded sans serif display typeface by Yoshimichi Ohira"
  homepage "https://fonts.google.com/specimen/Zen+Loop"

  font "ZenLoop-Italic.ttf"
  font "ZenLoop-Regular.ttf"

  zap :not_required
end
