class HarnessFull < Formula
  desc "Meta formula for the harness CLI and proxy binaries"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.72.tar.gz"
  sha256 "b80bbeb1bdce8cbeddcc906d97254401543207ac768dc857ae27b9646b62c6d6"
  version "0.5.72"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.72"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b62947818c25cafb6fa96256e261594079c74706d4cc813d8008bdc4c1e0ed1f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "4ab8ac2cd25335ff5189ee8f1deab4866313711401c5247e3ac133b2351fb625"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1527c9e2bc1096f8c4e3c1c8b9bcb305045e370c572a1f941af3b7271d73d610"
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
