# -
# ABC488/E
# 決め打ち二分探索
# 累積和（平均が Y 以上 <=> A[i] - Y の区間和が 0 以上）
# 座標圧縮・フェニック木（転倒数と同じ数え方）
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

N, K = gets.split.map(&:to_i)
A = gets.split.map(&:to_i)
# X >= Y <=> 平均が Y 以上の区間が NEED 個以上ある
NEED = N * (N + 1) / 2 - K + 1

# 平均が Y 以上の区間の個数
# B[i] = A[i] - Y の累積和を C とすると、C[l] <= C[r] (l < r) を満たす組の個数
count = -> y do
  csum = A.reduce([0]) { |acc, a| acc << acc[-1] + a - y }
  comp = csum.uniq.sort.each_with_index.to_h
  bit = FenwickTree.new(comp.size)
  csum.sum do |v|
    i = comp[v]
    res = bit.sum(0, i + 1) # 自分より前にある、自分以下の値の個数
    bit.add(i, 1)
    res
  end
end

# Y = 1 は必ず条件を満たし、Y = 10^9 + 1 は必ず満たさない
puts bsearch(10**9 + 1, 1) { |y| count.(y) >= NEED }
