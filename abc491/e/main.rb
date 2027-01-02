# -
# ABC491/E
# 条件の言い換え（羊ごとに、なりうる順番は 1 つの区間になる）
# 二分探索
# いもす法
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

N = gets.to_i
LR = Array.new(N) { gets.split.map(&:to_i) }

# 羊ごとに「何番目になりうるか」を求める。なりうる順番は 1 つの区間になる
#   最も早い: 自分は L で跳び、他は全員 R で跳ぶ => (R_j < L_i の数) + 1 番目
#   最も遅い: 自分は R で跳び、他は全員 L で跳ぶ => (L_j < R_i の数) 番目（L_i < R_i なので自分も含む）
# k 番目の答えは、k を含む区間の数なので、いもす法で数える
ls = LR.map(&:first).sort
rs = LR.map(&:last).sort

# 添字は 0-indexed の順番。[first, last) に 1 を足す
imos = [0] * (N + 1)
LR.each do |l, r|
  first = rs.bsearch_index { it > l }
  last = ls.bsearch_index { it > r } || N
  imos[first] += 1
  imos[last] -= 1
end

N.times { imos[it + 1] += imos[it] }
puts imos[0, N]