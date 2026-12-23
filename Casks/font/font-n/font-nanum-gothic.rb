cask "font-nanum-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/nanumgothic"
  name "Nanum Gothic"
  desc "Rounded sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Nanum+Gothic"

  font "NanumGothic-Bold.ttf"
  font "NanumGothic-ExtraBold.ttf"
  font "NanumGothic-Regular.ttf"

  zap :not_required
end
