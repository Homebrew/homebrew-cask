cask "font-gowun-batang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gowunbatang"
  name "Gowun Batang"
  desc "Transitional serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Gowun+Batang"

  font "GowunBatang-Bold.ttf"
  font "GowunBatang-Regular.ttf"

  zap :not_required
end
