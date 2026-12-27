# -
# ABC490/D
# 全探索:bit全探索
# 幅優先探索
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
N, M, Y = gets.split.map(&:to_i)
P = gets.split.map(&:to_i)
edges = Array.new(N) { [] }
M.times do
  u,v,c = gets.split.map(&:to_i).map(&:pred)
  edges[u] << [v, c]
  edges[v] << [u, c]
end

candidates = []
(1 << 8).times do |bit|
  candidates << bit if 8.times.filter_map { P[it] if bit[it] == 1 }.sum <= Y
end


ans = []
candidates.each do |bit|
  dists = [INF] * N
  dists[0] = 0
  log = [[0, 0]]
  until log.empty?
    pos, dist = log.shift
    if pos == N - 1
      ans << dists[pos]
      break
    end
    next if dist > dists[pos]
    edges[pos].each do |nxt, c|
      next if bit[c].zero? || dists[nxt] <= dist + 1
      dists[nxt] = dist + 1
      log << [nxt,  dists[nxt]]
    end
  end
end

puts ans.empty? ? -1 : ans.min