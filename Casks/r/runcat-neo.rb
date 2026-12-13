cask "runcat-neo" do
  version "1.2.0"
  sha256 "973e83da94d37772e44a43876cd1e1f3e7f86d14e3c2e479ad589d3ffdce4b89"

  url "https://github.com/runcat-dev/RunCatNeo/releases/download/#{version}/RunCatNeo_#{version}.dmg"
  name "RunCat Neo"
  desc "Menu bar system monitor using a running cat animation"
  homepage "https://runcat-dev.github.io/RunCatNeo/"

  livecheck do
    url :url
    regex(/^RunCatNeo[._-]v?(\d+(?:\.\d+)+)\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  depends_on macos: :tahoe

  # Renamed for consistency: app name is different in the Finder and in a shell.
  app "RunCatNeo.app", target: "RunCat Neo.app"

  zap trash: [
    "~/Library/Application Scripts/com.kyome.Neo.RunCat",
    "~/Library/Containers/com.kyome.Neo.RunCat",
  ]
end
