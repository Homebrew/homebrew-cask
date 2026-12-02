cask "font-mengshen-handwritten" do
  version "2.0.0,20261202-041802"
  sha256 "fc3028607b0059d9a1123aa261baa819ef702dc81c1b1610fd2d865c4ae3a991"

  url "https://github.com/MaruTama/Mengshen-pinyin-font/releases/download/v#{version.csv.second}/Mengshen-Handwritten.ttf"
  name "Mengshen Pinyin Handwritten"
  name "萌神拼音 手写体"
  desc "Handwriting-style Chinese font with pinyin pronunciation guides"
  homepage "https://github.com/MaruTama/Mengshen-pinyin-font"

  livecheck do
    url :url
    regex(/v?(\d+(?:\.\d+)+)/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        version = release["name"]&.[](regex, 1)
        next if version.blank?

        release_tag = release["tag_name"]&.tr("v", "")
        "#{version},#{release_tag}"
      end
    end
  end

  font "Mengshen-Handwritten.ttf"

  zap :not_required
end
