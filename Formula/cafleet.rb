class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.37.1.tar.gz"
  sha256 "e1463fa00e193bba4badcf9376590d56f3ec1a07d8b69d97fa693a6b1ea74ea1"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.37.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "4bc7d1644f8907002b368bb6fdddcea23a8b6dd9a0ee85632968fa7628a21685"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "24333e9b30af167c9b299581c44a5eda13cff1ba71e6e238f03466d13baa0ba8"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "59dbf56002d68ba8b3d90c2c919c77e8955515f7c9e72a2e947182394cecdee0"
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
