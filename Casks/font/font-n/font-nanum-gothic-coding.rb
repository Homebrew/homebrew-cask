cask "font-nanum-gothic-coding" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/nanumgothiccoding"
  name "Nanum Gothic Coding"
  desc "Handwritten typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Nanum+Gothic+Coding"

  font "NanumGothicCoding-Bold.ttf"
  font "NanumGothicCoding-Regular.ttf"

  zap :not_required
end
