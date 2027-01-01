class Localtop < Formula
  desc "Monitor coding agents, MCP workers, ports and GPU memory"
  homepage "https://github.com/jaimecab/localtop"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_arm do
    url "https://github.com/jaimecab/localtop/releases/download/v0.3.1/localtop-v0.3.1-aarch64-apple-darwin.tar.gz"
    sha256 "404a8ffbc8a8170a7d3d39b61baac158dfb420e4b94e704616fa54d5789cb34a"
  end
  on_intel do
    url "https://github.com/jaimecab/localtop/releases/download/v0.3.1/localtop-v0.3.1-x86_64-apple-darwin.tar.gz"
    sha256 "e60796a76afc400003503828e9ea120efe089b536e06bee7d2092a94be304de6"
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
