require_relative 'binary_search/node'
require_relative 'binary_search/traverse'
# Tree class for Binary Search Tree
class Tree
  attr_accessor :root, :array

  include Traverse

  def initialize(ary)
    @array = ary.sort.uniq
    @root = build_tree(@array)
  end

  def include?(value, tree = @root)
    return false if tree.nil?
    return true if tree.data == value

    left = include?(value, tree.left)
    right = include?(value, tree.right)
    return true if left || right

    false
  end

  def insert(value, tree = @root)
    if value > tree.data
      return insert(value, tree.right) unless tree.right.nil?

      tree.right = Node.new(value)
    elsif value < tree.data
      return insert(value, tree.left) unless tree.left.nil?

      tree.left = Node.new(value)
    end
  end

  def delete(value, root = @root)
    return root if root.nil?

    if root.data > value
      root.left = delete(value, root.left)
    elsif root.data < value
      root.right = delete(value, root.right)
    else
      return root.right if root.left.nil?
      return root.left if root.right.nil?

      succ = successor(root)
      root.data = succ.data
      root.right = delete(succ.data, root.right)
    end
    root
  end

  def successor(current)
    current = current.right
    current = current.left while !current.nil? && !current.left.nil?
    current
  end

  def height(root = @root, c_height = 0)
    return c_height if root.nil?

    left_height = height(root.left, c_height + 1)
    right_height = height(root.right, c_height + 1)
    [left_height, right_height].max
  end

  def depth(root = @root, total = 0)
    return total if root.nil?

    return total + 1 if root.left.nil? && root.right.nil?

    left = depth(root.left, total)
    right = depth(root.right, total)
    left + right
  end

  def balanced?(tree = @root)
    return true if tree.nil?

    left_height = height(tree.left)
    right_height = height(tree.right)
    return true if (left_height - right_height).abs <= 1 && balanced?(tree.right) && balanced?(tree.right)

    false
  end

  def rebalance
    @root = build_tree(inorder.to_a)
  end

  def pretty_print(node = @root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end

  private

  def build_tree(array)
    return nil if array.nil? || array.length <= 0

    middle = (array.length - 1) / 2
    root = Node.new(array[middle])

    root.left = build_tree(array[0...middle])
    root.right = build_tree(array[(middle + 1)..])
    root
  end
end
