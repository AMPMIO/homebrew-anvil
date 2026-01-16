# Homebrew formula for Anvil Development Framework
# Usage: brew tap AMPMIO/anvil && brew install anvil

class Anvil < Formula
  desc "AI-powered development framework for Claude Code with multi-agent coordination"
  homepage "https://github.com/AMPMIO/anvil-dev-framework"
  url "https://github.com/AMPMIO/anvil-dev-framework/archive/refs/tags/v0.1.8.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"
  head "https://github.com/AMPMIO/anvil-dev-framework.git", branch: "main"

  depends_on "node" => :recommended
  depends_on "git"

  def install
    # Install the main scripts
    libexec.install Dir["*"]

    # Create wrapper script
    (bin/"anvil").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/scripts/anvil" "$@"
    EOS

    # Make scripts executable
    chmod 0755, bin/"anvil"
    chmod 0755, libexec/"scripts/anvil"
  end

  def post_install
    ohai "Anvil Development Framework installed!"
    ohai "Run 'anvil --help' to get started"
    ohai "Initialize a project with: anvil init"
  end

  test do
    assert_match "anvil version", shell_output("#{bin}/anvil --version")
  end
end
