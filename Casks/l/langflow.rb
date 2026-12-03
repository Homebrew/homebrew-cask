cask "langflow" do
  arch arm: "aarch64", intel: "universal"

  version "1.13.1,v1.13.1"
  sha256 arm:   "00e01924c59196eddac8d427e6a1100be3727bad3fb85808c71d405aa8583acd",
         intel: "852c927f1801ed3abe6ac4527ceb944e020c25803eaf31fe84769236d9c3abac"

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
