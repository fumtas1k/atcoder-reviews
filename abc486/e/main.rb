# -
# ABC486/E
# 動的計画法:in-place DP
# 辺を重みの昇順に処理し、頂点ごとに「そこで終わる歩道の重みの和の最大値」を持つ
# 同じ重みの辺は、更新前の値から計算してからまとめて反映する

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

T = gets.to_i
ans = Array.new(T) do
  n, m = gets.split.map(&:to_i)
  uvc = Array.new(m) { gets.split.map(&:to_i) }
  # dp[v]: 頂点 v で終わる歩道（ここまでに見た重みの辺だけを使う）の重みの和の最大値
  dp = [0] * (n + 1)
  uvc.group_by(&:last).sort.each do |c, es|
    # 同じ重み c の辺を続けて使わないよう、更新前の dp から新しい値を全部作ってから反映する
    upd = es.flat_map { |u, v, _| [[u, dp[v] + c], [v, dp[u] + c]] }
    upd.each { |x, val| dp[x] = val if val > dp[x] }
  end
  dp.max
end
puts ans
