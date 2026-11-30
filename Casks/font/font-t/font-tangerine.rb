cask "font-tangerine" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tangerine"
  name "Tangerine"
  desc "Formal script typeface by Toshi Omagari"
  homepage "https://fonts.google.com/specimen/Tangerine"

  font "Tangerine-Bold.ttf"
  font "Tangerine-Regular.ttf"

  zap :not_required
end
