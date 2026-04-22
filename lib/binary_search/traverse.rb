# Traverse the Binary Tree
module Traverse
  def level_order
    return to_enum(:level_order) unless block_given?
    return self if @root.nil?

    queue = [@root]
    until queue.empty?
      node = queue.shift
      yield(node.data)

      queue << node.left if node.left
      queue << node.right if node.right
    end
    self
  end

  def preorder(root = @root, &block)
    return to_enum(:preorder, root) unless block_given?
    return if root.nil?

    yield(root.data)
    preorder(root.left, &block)
    preorder(root.right, &block)

    self
  end

  def inorder(root = @root, &block)
    return to_enum(:inorder, root) unless block_given?
    return if root.nil?

    inorder(root.left, &block)
    yield(root.data)
    inorder(root.right, &block)
  end

  def postorder(root = @root, &block)
    return to_enum(:postorder, root) unless block_given?
    return if root.nil?

    postorder(root.left, &block)
    postorder(root.right, &block)
    yield(root.data)
  end
end
