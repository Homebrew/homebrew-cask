cask "font-benchnine" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/benchnine"
  name "BenchNine"
  desc "Humanist sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/BenchNine"

  font "BenchNine-Bold.ttf"
  font "BenchNine-Light.ttf"
  font "BenchNine-Regular.ttf"

  zap :not_required
end
