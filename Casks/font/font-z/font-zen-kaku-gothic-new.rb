cask "font-zen-kaku-gothic-new" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zenkakugothicnew"
  name "Zen Kaku Gothic New"
  desc "Neo-grotesque sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Zen+Kaku+Gothic+New"

  font "ZenKakuGothicNew-Black.ttf"
  font "ZenKakuGothicNew-Bold.ttf"
  font "ZenKakuGothicNew-Light.ttf"
  font "ZenKakuGothicNew-Medium.ttf"
  font "ZenKakuGothicNew-Regular.ttf"

  zap :not_required
end
