cask "font-biz-udmincho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bizudmincho"
  name "BIZ UDMincho"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/BIZ+UDMincho"

  font "BIZUDMincho-Bold.ttf"
  font "BIZUDMincho-Regular.ttf"

  zap :not_required
end
