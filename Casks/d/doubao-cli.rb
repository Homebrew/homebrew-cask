cask "doubao-cli" do
  version "2.41.1"
  sha256 "7f6b9a51be94ab88340c96d124eb11a9013ef2fd02f0fc857232a14e02391dcf"

  url "https://lf-flow-web-cdn.doubao.com/obj/flow-doubao/doubao_cli/#{version}/doubao-cli-#{version}-darwin-arm64-signed-signed.tar.gz"
  name "Doubao CLI"
  desc "Command-line interface for Doubao AI"
  homepage "https://www.doubao.com/work/docs/zh-cn/doubao-cli"

  livecheck do
    url "https://registry.npmjs.org/@bytedance/doubao-cli/-/doubao-cli-#{version}.tgz"
    strategy :npm
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "doubao-cli-#{version}-darwin-arm64/doubao"

  uninstall script: {
    executable: "doubao-cli-#{version}-darwin-arm64/doubao",
    args:       ["--service-stop"],
  }

  zap trash: [
        "~/Library/.iphonems",
        "~/Library/Application Support/doubao_cli",
        "~/Library/Preferences/doubao.plist",
      ],
      rmdir: "~/Doubao"
end
