cask "sup" do
  version "0.1.4"
  sha256 "a6066d9a2e075ca070a108b22ba3c051c0ed0afaa6da2996953c80a8978217c8"

  url "https://usesup.dev/releases/v#{version}/sup-v#{version}-macos-universal.zip"
  name "Sup"
  desc "AI-powered terminal automator"
  homepage "https://usesup.dev/"

  livecheck do
    url "https://usesup.dev/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "sup"

  zap trash: [
    "~/.sup",
    "~/Library/LaunchAgents/dev.usesup.task.*.plist",
  ]
end



















