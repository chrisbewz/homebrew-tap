class AgentConfig < Formula
  include Language::Python::Virtualenv

  desc "CLI tool for deploying and managing AI coding agent configurations"
  homepage "https://github.com/chrisbewz/agent-config"
  url "https://github.com/chrisbewz/agent-config/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "3454aa27a42249db227ca9348255f677d209873b1cf48a64b1e250254f902f7c"
  license "MIT"
  head "https://github.com/chrisbewz/agent-config.git", branch: "main"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "agent-config #{version}", shell_output("#{bin}/agent-config --version")
    system bin/"agent-config", "--help"
  end
end
