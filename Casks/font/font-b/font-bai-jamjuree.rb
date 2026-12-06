cask "font-bai-jamjuree" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/baijamjuree"
  name "Bai Jamjuree"
  desc "Squarish sans serif typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Bai+Jamjuree"

  font "BaiJamjuree-Bold.ttf"
  font "BaiJamjuree-BoldItalic.ttf"
  font "BaiJamjuree-ExtraLight.ttf"
  font "BaiJamjuree-ExtraLightItalic.ttf"
  font "BaiJamjuree-Italic.ttf"
  font "BaiJamjuree-Light.ttf"
  font "BaiJamjuree-LightItalic.ttf"
  font "BaiJamjuree-Medium.ttf"
  font "BaiJamjuree-MediumItalic.ttf"
  font "BaiJamjuree-Regular.ttf"
  font "BaiJamjuree-SemiBold.ttf"
  font "BaiJamjuree-SemiBoldItalic.ttf"

  zap :not_required
end
