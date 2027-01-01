cask "font-maple-mono-normal-nl-nf-cn" do
  version "8.1"
  sha256 "9f6263f47a1dbe1f832c01f044d43ce1f73b2195001403e5e3b663b366b22748"

  url "https://github.com/subframe7536/Maple-font/releases/download/v#{version}/MapleMonoNormalNL-NF-CN-unhinted.zip"
  name "Maple Mono Normal NL NF CN"
  desc "Ligature-free coding font with conventional forms, CJK glyphs and terminal icons"
  homepage "https://font.subf.dev/en/"

  livecheck do
    cask "font-maple-mono"
  end

  font "MapleMonoNormalNL-NF-CN-Bold.ttf"
  font "MapleMonoNormalNL-NF-CN-BoldItalic.ttf"
  font "MapleMonoNormalNL-NF-CN-ExtraBold.ttf"
  font "MapleMonoNormalNL-NF-CN-ExtraBoldItalic.ttf"
  font "MapleMonoNormalNL-NF-CN-ExtraLight.ttf"
  font "MapleMonoNormalNL-NF-CN-ExtraLightItalic.ttf"
  font "MapleMonoNormalNL-NF-CN-Italic.ttf"
  font "MapleMonoNormalNL-NF-CN-Light.ttf"
  font "MapleMonoNormalNL-NF-CN-LightItalic.ttf"
  font "MapleMonoNormalNL-NF-CN-Medium.ttf"
  font "MapleMonoNormalNL-NF-CN-MediumItalic.ttf"
  font "MapleMonoNormalNL-NF-CN-Regular.ttf"
  font "MapleMonoNormalNL-NF-CN-SemiBold.ttf"
  font "MapleMonoNormalNL-NF-CN-SemiBoldItalic.ttf"
  font "MapleMonoNormalNL-NF-CN-Thin.ttf"
  font "MapleMonoNormalNL-NF-CN-ThinItalic.ttf"

  zap :not_required
end
