cask "font-ko-pub-batang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kopubbatang"
  name "Ko Pub Batang"
  desc "Korean serif typeface designed for book publishing"
  homepage "https://fonts.google.com/earlyaccess"

  font "KoPubBatang-Bold.ttf"
  font "KoPubBatang-Light.ttf"
  font "KoPubBatang-Regular.ttf"

  zap :not_required
end
