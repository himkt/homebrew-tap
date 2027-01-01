class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.46.0.tar.gz"
  sha256 "ab7fa33231baed5206d2cabb8f5fc9098f70e246c4a1908dc51c1b90c124ee97"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.46.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8bc2f346d8fa44299cb5e0f3133c487e91298fb646c2e452d74476c80b76b944"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "86431745691b74a0fa2533a30a2374b3cf2d01ea63b5eb81c09ddab7628756c4"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1de7847db53680edf7ec27066d8c7710f2e48be56422af66f5bfeb218d649b18"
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
