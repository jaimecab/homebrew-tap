class Localtop < Formula
  desc "Monitor coding agents, MCP workers, ports and GPU memory"
  homepage "https://github.com/jaimecab/localtop"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_arm do
    url "https://github.com/jaimecab/localtop/releases/download/v0.1.0/localtop-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "bb42897973ae556972d54feb07a654510296e6f0a7ebf9e93d553c0578a93c01"
  end
  on_intel do
    url "https://github.com/jaimecab/localtop/releases/download/v0.1.0/localtop-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "fb862b719873d17a4d3ceda8fec243e14f8bd6ce499fa94d172710305b86d35a"
  end

  depends_on :macos

  def install
    bin.install "localtop"
  end

  test do
    assert_match "localtop", shell_output("#{bin}/localtop --mock --once").downcase
  end
end
