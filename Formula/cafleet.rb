class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.39.0.tar.gz"
  sha256 "f615d6c535099954fc0e7861d952e941d87e9ff32f2e7a6e23a28178a1831232"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.39.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "c1c759e412b84e18868c0a3ade95ea596e3ada0249f32242ccbd56a51872bf80"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4809bc458b19bf8499149c2a3662d9659999e04659d509f2bf35d1426e611e1b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a0c2265129dbcca947a771294bc7fd293ff8acb99888c5aabfc6729a82a7b0e1"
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
