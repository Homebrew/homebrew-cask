cask "mitmproxy" do
  arch arm: on_system_conditional(macos: "arm64", linux: "aarch64"), intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "12.3.2"
  sha256 arm:          "4ed01ce49be12ba56c0f07f209fd720bfaeab97309e8567709b02078b2971bd8",
         arm64_linux:  "5fb889f1366628d15ebbdfd713a82548fa76a2e94cc4e64dcb41b76dea1148a3",
         x86_64_linux: "76d44fbaaf15eeedad04477e768de6e13053ce03ca137be9676c1a90d80e4042"

  on_macos do
    depends_on arch: :arm64

    binary "mitmproxy.app/Contents/MacOS/mitmdump"
    binary "mitmproxy.app/Contents/MacOS/mitmproxy"
    binary "mitmproxy.app/Contents/MacOS/mitmweb"
  end
  on_linux do
    binary "mitmdump"
    binary "mitmproxy"
    binary "mitmweb"
  end

  url "https://downloads.mitmproxy.org/#{version}/mitmproxy-#{version}-#{os}-#{arch}.tar.gz"
  name "mitmproxy"
  desc "Intercept, modify, replay, save HTTP/S traffic"
  homepage "https://mitmproxy.org/"

  # The downloads page (https://mitmproxy.org/downloads/) uses an XML file to
  # dynamically generate the list of version directories on load.
  livecheck do
    url "https://downloads.mitmproxy.org/list"
    strategy :xml do |xml|
      xml.get_elements("//Prefix").map do |item|
        item.text&.strip&.delete_suffix("/")
      end
    end
  end

  zap trash: "~/.mitmproxy"
end
