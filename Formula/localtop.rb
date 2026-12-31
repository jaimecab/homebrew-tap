class Localtop < Formula
  desc "Monitor coding agents, MCP workers, ports and GPU memory"
  homepage "https://github.com/jaimecab/localtop"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_arm do
    url "https://github.com/jaimecab/localtop/releases/download/v0.2.0/localtop-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "a0c612034e3e84706683760922f7526110f7538d52ec3393e7d30f8d37f90b05"
  end
  on_intel do
    url "https://github.com/jaimecab/localtop/releases/download/v0.2.0/localtop-v0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "1c3b8ffb55916c45c9fd9ea81920dc4d41e4a84c7fc8ab6df12643b9cf0b3e49"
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
