cask "kubetail-app" do
  version "0.1.2"
  sha256 "d8e5dd92f85eb57f6b8a20ba3de74b0c898efff740d9cf5b403f892e93b8eb43"

  url "https://github.com/kubetail-org/kubetail/releases/download/desktop%2Fv#{version}/kubetail-desktop-#{version}-darwin-universal.dmg"
  name "Kubetail"
  desc "AI-first monitoring and troubleshooting app for Kubernetes"
  homepage "https://www.kubetail.com/"

  livecheck do
    url :url
    regex(%r{^desktop/v?(\d+(?:\.\d+)+)$}i)
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Kubetail.app"

  zap trash: [
    "~/Library/Application Support/Kubetail",
    "~/Library/Caches/com.kubetail.desktop",
    "~/Library/Caches/Kubetail",
    "~/Library/Logs/Kubetail",
    "~/Library/WebKit/com.kubetail.desktop",
  ]
end
