cask "font-maple-mono-nl-nf" do
  version "8.1"
  sha256 "9a4d98640c6d9360e95267634bbd9700abfa28bdb71e0d02712af447ed41169e"

  url "https://github.com/subframe7536/Maple-font/releases/download/v#{version}/MapleMonoNL-NF-unhinted.zip"
  name "Maple Mono NL NF"
  desc "Ligature-free coding font with Nerd Fonts icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    cask "font-maple-mono"
  end

  font "MapleMonoNL-NF-Bold.ttf"
  font "MapleMonoNL-NF-BoldItalic.ttf"
  font "MapleMonoNL-NF-ExtraBold.ttf"
  font "MapleMonoNL-NF-ExtraBoldItalic.ttf"
  font "MapleMonoNL-NF-ExtraLight.ttf"
  font "MapleMonoNL-NF-ExtraLightItalic.ttf"
  font "MapleMonoNL-NF-Italic.ttf"
  font "MapleMonoNL-NF-Light.ttf"
  font "MapleMonoNL-NF-LightItalic.ttf"
  font "MapleMonoNL-NF-Medium.ttf"
  font "MapleMonoNL-NF-MediumItalic.ttf"
  font "MapleMonoNL-NF-Regular.ttf"
  font "MapleMonoNL-NF-SemiBold.ttf"
  font "MapleMonoNL-NF-SemiBoldItalic.ttf"
  font "MapleMonoNL-NF-Thin.ttf"
  font "MapleMonoNL-NF-ThinItalic.ttf"

  zap :not_required
end
