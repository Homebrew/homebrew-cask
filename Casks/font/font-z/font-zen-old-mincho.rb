cask "font-zen-old-mincho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zenoldmincho"
  name "Zen Old Mincho"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Zen+Old+Mincho"

  font "ZenOldMincho-Black.ttf"
  font "ZenOldMincho-Bold.ttf"
  font "ZenOldMincho-Medium.ttf"
  font "ZenOldMincho-Regular.ttf"
  font "ZenOldMincho-SemiBold.ttf"

  zap :not_required
end
