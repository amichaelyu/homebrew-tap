class SmbAutoreconnect < Formula
  desc "Keep network shares mounted and in the Finder sidebar"
  homepage "https://github.com/amichaelyu/launchAgents/tree/main/smb-autoreconnect"
  url "https://github.com/amichaelyu/launchAgents/archive/refs/tags/v1.7.1.tar.gz"
  version "0.7.1"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

  depends_on :macos

  def install
    system "swiftc", "-O", "-suppress-warnings", "smb-autoreconnect/src/sidebar.swift",
           "-o", "smb-autoreconnect-sidebar"
    libexec.install "smb-autoreconnect-sidebar"
    bin.install "smb-autoreconnect/bin/smb-autoreconnect"
    pkgshare.install "smb-autoreconnect/shares.example"
  end

  service do
    run opt_bin/"smb-autoreconnect"
    run_type :interval
    interval 15
    process_type :background
    log_path var/"log/smb-autoreconnect.log"
    error_log_path var/"log/smb-autoreconnect.log"
  end

  def caveats
    <<~EOS
      Start the background agent:
        brew services start smb-autoreconnect

      Shares you mount in Finder are added to ~/.config/smb-autoreconnect/shares,
      remounted when their server is reachable, and kept in the sidebar.
      Prefix a line with ! to stop tracking that share.
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/smb-autoreconnect --help")
    assert_path_exists libexec/"smb-autoreconnect-sidebar"
  end
end
