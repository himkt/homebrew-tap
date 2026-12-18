class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.38.1.tar.gz"
  sha256 "f7c4648babc68a13ab03a98ce0c94154b5e04c6dfa13baecb013fcaf74254a97"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.38.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "4ecff24dab34be9b0c10ff327613cd3b4e634e616c6e1b6b524ebd862feb3a89"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ee1b601e3da8eb9ec85cbd5c3a92cfb74d01a24a2f66833138ef6ce2a0a0ac3c"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1c936063d31bb16f7bb7bca181fe9deb26fcbca8577015bee396a73e142b63a1"
  end

  # mise.toml pins the whole toolchain (node, pnpm, rust, zig), so it is the only build dep
  depends_on "mise" => :build

  def install
    ENV["MISE_DATA_DIR"] = buildpath/".mise/data"
    ENV["MISE_CACHE_DIR"] = buildpath/".mise/cache"
    ENV["MISE_STATE_DIR"] = buildpath/".mise/state"
    ENV["MISE_CONFIG_DIR"] = buildpath/".mise/config"
    ENV["MISE_YES"] = "1"
    system "mise", "trust", "--all"
    system "mise", "install"
    system "mise", "run", "//admin:install"
    system "mise", "run", "//cafleet:build"
    bin.install "cafleet/target/release/cafleet"
  end
end
