# -
# ABC489/E
# 条件の言い換え（2 本の弧で円を覆う <=> 始点が手前の弧の穴が、もう一方の弧に含まれる）
# 平面走査（区間の包含を数える）
# フェニック木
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
SL = Array.new(N) { gets.split.map(&:to_i) }

# S を小さい方とする組 (i, j) が全戸を覆う
#   <=> i が配れなかった区間 [S_i + L_i, S_i + M) が j の区間 [S_j, S_j + L_j) に含まれる
#   <=> S_j <= S_i + L_i かつ S_j + L_j >= S_i + M
# 位置の昇順に走査し、区間の始点 S_j が来たら右端 S_j + L_j を BIT に入れ、
# 穴の始点 S_i + L_i が来たら、入っている右端のうち S_i + M 以上のものを数える
# 同じ位置では始点を先に処理する（S_j = S_i + L_i も覆える）
events = []
SL.each do |s, l|
  events << [s, 0, s + l]
  events << [s + l, 1, s + M]
end
events.sort!

bit = FenwickTree.new(2 * M + 1)
ans = 0
events.each do |_, type, v|
  if type == 0
    bit.add(v, 1)
  else
    ans += bit.sum(v, 2 * M + 1)
  end
end

puts ans
