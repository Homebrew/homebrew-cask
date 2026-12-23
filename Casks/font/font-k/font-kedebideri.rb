cask "font-kedebideri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kedebideri"
  name "Kedebideri"
  desc "Humanist sans serif typeface by SIL International"
  homepage "https://fonts.google.com/specimen/Kedebideri"

  font "Kedebideri-Black.ttf"
  font "Kedebideri-Bold.ttf"
  font "Kedebideri-ExtraBold.ttf"
  font "Kedebideri-Medium.ttf"
  font "Kedebideri-Regular.ttf"
  font "Kedebideri-SemiBold.ttf"

  zap :not_required
end
