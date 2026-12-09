cask "halfpane" do
  version "1.0.0"
  sha256 "438fe61b852c177b013d4737268b0e7f798cd324d18d74d61138aeaa9b724f17"

  url "https://static.aqi.anybuddy.cn/u/hofeng/halfpane/#{version}/HalfPane-#{version}.dmg",
      verified: "static.aqi.anybuddy.cn/u/hofeng/halfpane/"
  name "分屏大师"
  desc "Menu bar window splitter that snaps the focused window to fixed positions"
  homepage "https://static.aqi.anybuddy.cn/u/hofeng/halfpane/"

  livecheck do
    url "https://static.aqi.anybuddy.cn/u/hofeng/halfpane/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "分屏大师.app"

  zap trash: "~/Library/Application Support/HalfPane"
end
