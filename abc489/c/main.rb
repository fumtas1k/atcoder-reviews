# -
# ABC489/C
# 条件の言い換え（空いている <=> R <= S または L >= E、両方は成り立たない）
# クエリ先読み（オフライン処理）（クエリと予約を同じ向きにソートし、条件を満たした予約を先頭から捨てる）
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

N, Q = gets.split.map(&:to_i)
LR = Array.new(N) { gets.split.map(&:to_i) }
r_sorted = LR.sort_by(&:last)
l_reverse = LR.sort_by(&:first).reverse
SE = Array.new(Q) { |i| gets.split.map(&:to_i).then { [_1, i, _2] } }
s_sorted = SE.sort_by(&:first)
e_reverse = SE.sort_by(&:last).reverse
ans = [0] * Q

s_sorted.each do |s, i, e|
  r_sorted.shift while !r_sorted.empty? && r_sorted[0][1] <= s
  ans[i] += N - r_sorted.size
end

e_reverse.each do |s, i, e|
  l_reverse.shift while !l_reverse.empty? && l_reverse[0][0] >= e
  ans[i] += N - l_reverse.size
end

puts ans