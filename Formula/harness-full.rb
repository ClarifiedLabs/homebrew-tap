class HarnessFull < Formula
  desc "Meta formula for the harness CLI and proxy binaries"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.73.tar.gz"
  sha256 "7f60f8e008b79df571269388dd93ba16c9d348775461296f4658ec25e34712ff"
  version "0.5.73"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.73"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "2088219f249c4337d6d315519db4169c224759f6c6194014334a918064bfeda7"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "4742c366bd176bbddf6f2e8b76c91c276ee2d6b3418d193be1c33565c879eec2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "42b794b559a0326ad927b099e0d6887cd4832ab6ee32bf39914b4188d6fd6638"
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
