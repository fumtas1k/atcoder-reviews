# -
# ABC490/E
# 貪欲法（期限の近いものからやめる）
# 両端キュー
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

# 左の列から順に、続いているまとめ買いの数をちょうど A[i] に合わせる
#   足りない => 不足分を列 i から新しく始める（始めた数の合計が答え）
#   多い     => 古いものからやめる（新しいもののほうが先の列まで続けられる）
# A[i] が大きいので [始めた列, 個数] にまとめて持つ。始めた順に並ぶので、減らすのは常に先頭から
que = []
active = 0
ans = 0
A.each_with_index do |a, i|
  # 長さ K に達したものは続けられない
  active -= que.shift[1] if !que.empty? && que[0][0] == i - K

  if active < a
    que << [i, a - active]
    ans += a - active
  end

  while active > a
    cnt = [active - a, que[0][1]].min
    que[0][1] -= cnt
    active -= cnt
    que.shift if que[0][1].zero?
  end
  active = a
end

puts ans
