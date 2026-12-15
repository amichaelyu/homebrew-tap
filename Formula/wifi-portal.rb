class WifiPortal < Formula
  desc "Automatically accept Wi-Fi captive portal terms on macOS"
  homepage "https://github.com/amichaelyu/launchAgents/tree/main/wifi-portal"
  url "https://github.com/amichaelyu/launchAgents/archive/refs/tags/v1.5.0.tar.gz"
  version "0.1.0"
  sha256 "590568c75628cad7ac99d288c22106ecc4f183a30f4008df5f82210805f469d7"

  depends_on :macos

  def install
    system "swiftc", "-O", "-swift-version", "5", "-suppress-warnings", "-framework", "WebKit",
           "wifi-portal/src/engine.swift", "-o", "wifi-portal-engine"
    libexec.install "wifi-portal-engine", "wifi-portal/src/accept.js"
    bin.install "wifi-portal/bin/wifi-portal"
    pkgshare.install "wifi-portal/recipes.example.json"
  end

  def caveats
    <<~EOS
      To accept Wi-Fi sign-in pages automatically on every network change, run:
        wifi-portal install-agent

      Recipes for portals the generic rules get wrong go in
      ~/.config/wifi-portal/recipes.json (example: #{opt_pkgshare}/recipes.example.json).

      Before uninstalling, run:
        wifi-portal uninstall-agent
    EOS
  end

  test do
    assert_match "install-agent", shell_output("#{bin}/wifi-portal --help")
    assert_path_exists libexec/"wifi-portal-engine"
    assert_path_exists libexec/"accept.js"
  end
end
