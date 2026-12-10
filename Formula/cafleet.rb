class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.37.4.tar.gz"
  sha256 "45f228b481bd20bcb95f56a1ec5fa409ae82e4b48efeec947aece6f3c5ed06aa"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.37.4"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "06b3a45709375efcb33fe3a255d757d94dcb4f6ac3c2b873c52f02cd12d2d968"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7c628a12692204decbe4a6e0fc610a22a38ffff7ec6a183a855d869c0e59e3e1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "6cd5c202b8d23033fcfd89ad1b88a1df64ab8d92d73118b4556cf7a51854448c"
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
