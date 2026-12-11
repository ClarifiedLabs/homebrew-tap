class HarnessFull < Formula
  desc "Meta formula for the harness CLI and proxy binaries"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.70.tar.gz"
  sha256 "902960b6d55ff24bd5fb1b11640fe76d126be5229fe60a2b0609bff1c16dbd0b"
  version "0.5.70"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.70"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "2bf7cfbf2817cc1952bb55c08bb0b201f4199709aabaa20e54586419cd8841e0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "fe56c52b1bc63ad84a062bbbe4a573dbb40fc55e482f92155a3438ef29baa341"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "077e5dea698f652db74ac35ec9f6ef1702fa050c00c297d465b4d6967f11b028"
  end

  depends_on "harness"
  depends_on "harness-model-proxy"
  depends_on "harness-mcp-proxy"

  def install
    pkgshare.mkpath
    (pkgshare/"README").write "harness-full installs the harness CLI, model proxy, and MCP proxy formulae.\n"
  end

  test do
    assert_predicate HOMEBREW_PREFIX/"bin/harness", :exist?
    assert_predicate HOMEBREW_PREFIX/"bin/harness-model-proxy", :exist?
    assert_predicate HOMEBREW_PREFIX/"bin/harness-mcp-proxy", :exist?
  end
end
