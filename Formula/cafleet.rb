class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.37.3.tar.gz"
  sha256 "9fcefc5ac40f113696ad99d2fd7a3c0c236c460576ed337bb46e7d14c6401cad"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.37.3"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "e8c1ce9d21056236399c0983188fdeae9a90e5d88b366720fa9378f4e73863ba"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "db70dbfdcb7144f49d86a607f3a13e399d840536c2e062d103eda500e0aeed25"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "60fadca025d805ebf465a68b6a734404d20b0e0bd49193cab62cfa71cb111504"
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
