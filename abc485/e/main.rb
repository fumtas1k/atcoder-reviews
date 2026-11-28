# -
# ABC485/E
# 幅優先探索
# 頂点ごとに最後の色が違う到達を 2 つまで持つ

require "set"
require "rbtree"
require "ac-library-rb/dsu"
require "ac-library-rb/segtree"
require "ac-library-rb/priority_queue"
require "ac-library-rb/fenwick_tree"
include AcLibraryRb

# 指定された座標がグリッド（二次元配列）の範囲内に収まっているかを判定します。
#
# @param r [Integer] 行番号（Row index）
# @param c [Integer] 列番号（Column index）
# @param h [Integer] グリッドの高さ（総行数 / Height）
# @param w [Integer] グリッドの幅（総列数 / Width）
# @return [Boolean] 範囲内であれば `true`、範囲外であれば `false`
def inside?(r, c, h, w)
  0 <= r && r < h && 0 <= c && c < w
end

# 条件を満たす境界値を二分探索（バイナリサーチ）によって求めます。
#
# @param ng [Integer] 条件を満たさない（または満たす）探索の開始点の一方
# @param ok [Integer] 条件を満たす（または満たさない）探索の開始点の他方
# @yieldparam mid [Integer] 現在探索中の判定対象となる中央値
# @yieldreturn [Boolean] `mid` が条件を満たしている（`ok` 側に属する）場合は `true`、満たしていない（`ng` 側に属する）場合は `false`
# @return [Integer] 条件を満たす（または満たさない）境界の `ok` 側の値
def bsearch(ng, ok)
  while (ok - ng).abs > 1
    mid = (ok + ng) / 2
    yield(mid) ? ok = mid : ng = mid
  end
  ok
end

# MOD = 998244353
MOD = 10 ** 9 + 7
INF = 1 << 60

N, M = gets.split.map(&:to_i)
edges = Array.new(N) { [] }
M.times do
  u, v, c = gets.split.map(&:to_i)
  edges[u - 1] << [v - 1, c]
end

# dists[v]: v への到達 [最後の色, 距離] を、色が違うものだけ短い順に 2 つまで
dists = Array.new(N) { [] }
# キュー（各要素は [頂点, 最後の色, 距離]。色 0 はまだ道路を通っていないことを表す）
queue = [[0, 0, 0]]
until queue.empty?
  pos, last, dist = queue.shift
  edges[pos].each do |nxt, c|
    next if c == last
    if dists[nxt].empty? || (dists[nxt].size == 1 && dists[nxt][0][0] != c)
      dists[nxt] << [c, dist + 1]
      queue << [nxt, c, dist + 1]
    end
  end
end

puts dists[N - 1].empty? ? -1 : dists[N - 1][0][1]
