class Localtop < Formula
  desc "Monitor coding agents, MCP workers, ports and GPU memory"
  homepage "https://github.com/jaimecab/localtop"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_arm do
    url "https://github.com/jaimecab/localtop/releases/download/v0.3.0/localtop-v0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "478773e445c5898c9a501dd68cb27fbdf8d63030f11307c1793d8f6377fbad3a"
  end
  on_intel do
    url "https://github.com/jaimecab/localtop/releases/download/v0.3.0/localtop-v0.3.0-x86_64-apple-darwin.tar.gz"
    sha256 "8a505b9632aea877d8998363e52b1a30483992082ed5c2ebbbdf1c02f60bee3e"
  end

  depends_on :macos

  def install
    bin.install "localtop"
  end

  test do
    assert_equal "localtop #{version}", shell_output("#{bin}/localtop --version").strip
    assert_match "localtop", shell_output("#{bin}/localtop --mock --once").downcase
  end
end
