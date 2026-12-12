class HarnessFull < Formula
  desc "Meta formula for the harness CLI and proxy binaries"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.71.tar.gz"
  sha256 "dcda2a1cfae142f103452eea90d5e201cd7e91c2c62eafa8944d6a90792ee026"
  version "0.5.71"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.71"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d9dc90498e0beac42c99a475b6e6b169bb998f0167ecb7218ca524cbcfd541bc"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "516bc38d53dfee5975c9c4fedc3e8d30ea777c1ccec79e2e637750f0819f91ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f5e4ad80ee352d15eda528665d0789d21b4b3eb83852c50e8d70c8191f07b69a"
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
