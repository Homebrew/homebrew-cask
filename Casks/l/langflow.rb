cask "langflow" do
  arch arm: "aarch64", intel: "universal"

  version "1.14.0,v1.14.0"
  sha256 arm:   "10de41ac2d4ad15115f3fdb5ea87866c7db30c9f6b5b13a277673d816cedd31d",
         intel: "255d8c9fff330bb6cbb20524114be4f49a7eacb5106b0293a0eed94e299a9376"

  release_tag = version.csv.second || version
  url "https://github.com/langflow-ai/langflow/releases/download/#{release_tag}/Langflow_#{version.csv.first}_#{arch}.dmg"
  name "Langflow Desktop"
  desc "Low-code AI-workflow building tool"
  homepage "https://www.langflow.org/desktop"

  livecheck do
    url :url
    regex(/^Langflow[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]  || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          next match[1] if match[1] == release["tag_name"]

          "#{match[1]},#{release["tag_name"]}"
        end
      end.flatten
    end
  end

  depends_on macos: :ventura

  app "Langflow .app"

  zap trash: [
    "~/.langflow",
    "~/Library/Application Support/com.LangflowDesktop",
    "~/Library/Caches/com.Langflow",
    "~/Library/Caches/com.LangflowDesktop",
    "~/Library/Caches/langflow",
    "~/Library/Logs/com.Langflow",
    "~/Library/Logs/com.LangflowDesktop",
    "~/Library/Preferences/com.Langflow.plist",
    "~/Library/Preferences/com.LangflowDesktop.plist",
    "~/Library/WebKit/com.Langflow",
    "~/Library/WebKit/com.LangflowDesktop",
  ]
end
