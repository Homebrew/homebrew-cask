cask "font-mengshen-handwritten" do
  version "2.0.1,2.0.1"
  sha256 "8023b7bb16d26754337d315f4831e4534dbe0d73f1b2fd1edf9bebd940546575"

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
