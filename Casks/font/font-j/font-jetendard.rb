cask "font-jetendard" do
  version "0.1.1"
  sha256 "0267cfb760225841d5b8e150ffb874ccfe39a2f0eb10973e02761a4b9c99c853"

  url "https://github.com/kuskhan/jetendard/releases/download/v#{version}/Jetendard-TTF.zip"
  name "Jetendard"
  desc "JetBrains Mono variant with Pretendard Hangul and Nerd Fonts icons"
  homepage "https://github.com/kuskhan/jetendard"

  font "ttf/Jetendard-Bold.ttf"
  font "ttf/Jetendard-BoldItalic.ttf"
  font "ttf/Jetendard-ExtraBold.ttf"
  font "ttf/Jetendard-ExtraBoldItalic.ttf"
  font "ttf/Jetendard-ExtraLight.ttf"
  font "ttf/Jetendard-ExtraLightItalic.ttf"
  font "ttf/Jetendard-Italic.ttf"
  font "ttf/Jetendard-Light.ttf"
  font "ttf/Jetendard-LightItalic.ttf"
  font "ttf/Jetendard-Medium.ttf"
  font "ttf/Jetendard-MediumItalic.ttf"
  font "ttf/Jetendard-Regular.ttf"
  font "ttf/Jetendard-SemiBold.ttf"
  font "ttf/Jetendard-SemiBoldItalic.ttf"
  font "ttf/Jetendard-Thin.ttf"
  font "ttf/Jetendard-ThinItalic.ttf"

  zap :not_required
end
