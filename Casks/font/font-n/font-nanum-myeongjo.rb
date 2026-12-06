cask "font-nanum-myeongjo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/nanummyeongjo"
  name "Nanum Myeongjo"
  desc "Old-style serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Nanum+Myeongjo"

  font "NanumMyeongjo-Bold.ttf"
  font "NanumMyeongjo-ExtraBold.ttf"
  font "NanumMyeongjo-Regular.ttf"

  zap :not_required
end
