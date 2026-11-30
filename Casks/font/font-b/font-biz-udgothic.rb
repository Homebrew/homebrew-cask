cask "font-biz-udgothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bizudgothic"
  name "BIZ UDGothic"
  desc "Sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/BIZ+UDGothic"

  font "BIZUDGothic-Bold.ttf"
  font "BIZUDGothic-Regular.ttf"

  zap :not_required
end
