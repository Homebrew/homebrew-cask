cask "anythingllm" do
  arch arm: "-Silicon"

  version "1.21.0"
  sha256 :no_check

  url "https://cdn.anythingllm.com/latest/AnythingLLMDesktop#{arch}.dmg",
      referer: "homebrew-cask"
  name "AnythingLLM"
  desc "Private desktop AI chat application"
  homepage "https://anythingllm.com/"

  livecheck do
    url "https://cdn.anythingllm.com/latest/version.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :ventura

  app "AnythingLLM.app"

  zap trash: [
    "~/Library/Application Support/anythingllm-desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.anythingllm.sfl*",
    "~/Library/Preferences/com.anythingllm.plist",
  ]
end
