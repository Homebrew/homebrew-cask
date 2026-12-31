cask "doubao-cli" do
  version "2.43.1"
  sha256 "56a10998192aa99e6e10c29efa20adf0c8f7cfbc4d4e35e874a2d636910cb6b8"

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
