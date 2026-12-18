class WifiPortal < Formula
  desc "Automatically accept Wi-Fi captive portal terms on macOS"
  homepage "https://github.com/amichaelyu/launchAgents/tree/main/wifi-portal"
  url "https://github.com/amichaelyu/launchAgents/archive/refs/tags/v1.6.0.tar.gz"
  version "0.2.0"
  sha256 "68f31dd73332c3204b072449a9eab0630cc465c2270204e5c8aa1602b8dcfd88"

  depends_on :macos

  def install
    # Wi-Fi Portal.app: the engine plus accept.js, as an app so its
    # notifications have their own name and clicking one opens the app.
    system "wifi-portal/build.sh", buildpath/"out", version.to_s
    libexec.install "out/Wi-Fi Portal.app"
    bin.install "wifi-portal/bin/wifi-portal"
    pkgshare.install "wifi-portal/recipes.example.json"
  end

  def caveats
    <<~EOS
      To accept Wi-Fi sign-in pages automatically on every network change, run:
        wifi-portal install-agent
      and allow notifications from Wi-Fi Portal when macOS asks. Run it again
      after upgrading, so macOS knows the app's new location.

      Recipes for portals the generic rules get wrong go in
      ~/.config/wifi-portal/recipes.json (example: #{opt_pkgshare}/recipes.example.json).

      Before uninstalling, run:
        wifi-portal uninstall-agent
    EOS
  end

  test do
    assert_match "install-agent", shell_output("#{bin}/wifi-portal --help")
    assert_path_exists libexec/"Wi-Fi Portal.app/Contents/MacOS/wifi-portal-engine"
    assert_path_exists libexec/"Wi-Fi Portal.app/Contents/Resources/accept.js"
  end
end
