require_relative 'lib/binary_search'

test = Tree.new(
  [
    1, 3, 4, 10, 12, 13, 16, 21, 22, 24,
    25, 32, 34, 39, 40, 41, 43, 47, 48, 50,
    52, 53, 55, 57, 58, 59, 63, 64, 65, 68,
    70, 71, 74, 77, 81, 86, 91, 95, 96, 100,
    112, 114, 117, 126, 144, 149, 174
  ]
)

# * Check: should return 57
p test.root.data

# ---

# * Check: should return true
p test.inorder.to_a == test.array

# ---

# * Check: should return true
p test.preorder.to_a.first == test.root.data

# ---

# * Check: should return true
p test.postorder.to_a.last == test.root.data

# ---

# * Check: should return true
p test.include?(57)
p test.include?(100)
p test.include?(1)

# ---

# * Check: should return false
p test.include?(999)

# ---

# ^ Insert values
test.insert(200)
test.insert(0)

# * Check: should return true
p test.include?(200)
p test.include?(0)

# ---

# ^ Delete leaf node
test.delete(1)

# * Check: should return false
p test.include?(1)

# ---

# ^ Delete root node
test.delete(57)

# * Check: should return 58
p test.root.data

# ---

# * Check: should return Integer
p test.height.is_a?(Integer)

# ---

# * Check: should return Integer
p test.depth(test.root).is_a?(Integer)

# ---

# * Check: should return true
p test.balanced?

# ---

# ^ Force imbalance
test.insert(1000)
test.insert(2000)
test.insert(3000)

# * Check: should return false
p test.balanced?

# ---

# ^ Rebalance tree
test.rebalance

# * Check: should return true
p test.balanced?

# ---

# * Check: should return Integer
p test.level_order.to_a.first.is_a?(Integer)

# * Check: should return Integer
p test.preorder.to_a.first.is_a?(Integer)

# * Check: should return Integer
p test.inorder.to_a.first.is_a?(Integer)

# * Check: should return Integer
p test.postorder.to_a.first.is_a?(Integer)

# ---

# ^ Final tree print
test.pretty_print

# & ChatGPT hepled write some of these tests and notes, not the program itself.
