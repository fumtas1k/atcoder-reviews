# -
# ABC491/C
# 全探索:順列全探索
# 基数変換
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
MAX = 10 ** 9
S = gets.chomp.chars.map(&:to_i)
B = gets.to_i
b = B
pows = []
while b < MAX
  pows << b
  b *= B
end

pows.reverse!

convert = ->(arr) do
  num = arr.join.to_i
  res = []
  pows.each do |pow|
    div, mod = num.divmod(pow)
    next if div.zero? && res.empty?
    num = mod
    res << div
  end
  res << num# unless num.zero?
  res.sort
end

ans = []
S.permutation.each do |perm|
  next if perm[0].zero?
  if perm.sort == convert[perm]
    ans << perm.join
  end
end

puts ans.sort.uniq