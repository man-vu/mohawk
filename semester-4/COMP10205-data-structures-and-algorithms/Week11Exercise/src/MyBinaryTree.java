import java.util.Comparator;

public class MyBinaryTree<T> {
    public boolean containsHelper(BNode<T> tree, T data) {
        if (tree == null)
            return false;

        int compareResult = c.compare(data, tree.data);
        if (compareResult < 0) {
            return containsHelper(tree.left, data);
        } else if (compareResult > 0) {
            return containsHelper(tree.right, data);
        } else {
            return true;
        }
    }

    public int maxDepth() {
        return maxDepth(root);
    }

    public int maxDepth(BNode<T> root) {
        if (root == null) {
            return 0;
        }
        if (root.left == null) {
            return 1 + maxDepth(root.right);
        } else if (root.right == null) {
            return 1 + maxDepth(root.left);
        } else {
            return 1 + Math.max(maxDepth(root.right), maxDepth(root.left));
        }
    }

    public boolean contains(T data) {
        return containsHelper(root, data);
    }

    class BNode<T> {
        T data;
        BNode<T> left;
        BNode<T> right;

        public BNode(T value, BNode<T> leftTree, BNode<T> rightTree) {
            data = value;
            left = leftTree;
            right = rightTree;
        }
    }

    private BNode<T> root;
    private Comparator<T> c;

    public MyBinaryTree(Comparator<T> compare) {
        root = null;
        c = compare;
    }

    public void add(T item) {
        add(root, new BNode(item, null, null));
    }

    private void add(BNode<T> tree, BNode<T> newNode) {
        if (root == null) root = newNode;
        else if (c.compare(newNode.data, tree.data) < 0) {
            if (tree.left == null) tree.left = newNode;
            else add(tree.left, newNode);
        } else {
            if (tree.right == null) tree.right = newNode;
            else add(tree.right, newNode);
        }
    }

    public void print() {
        print(root);
    }

    private void print(BNode node) {
        if (node != null) {
            print(node.left);
            System.out.println(node.data);
            print(node.right);
        }
    }

    public String toString() {
        return toString(root);
    }

    public String toString(BNode node) {
        if (node != null)
            return toString(node.left) + node.data.toString() + "," + toString(node.right);
        else return "";
    }

    private class RemovalResult<T> {
        BNode<T> node;
        BNode<T> tree;

        RemovalResult(BNode<T> node, BNode<T> tree) {
            this.node = node;
            this.tree = tree;
        }
    }

    public boolean remove(T item) {
        RemovalResult result = remove(root, item);
        if (result == null)   // Item was not found in tree
            return false;
        else {
            root = result.tree;
            return true;
        }
    }

    private RemovalResult remove(BNode<T> tree, T item) {
        if (tree == null)  // Item not found
            return null;

        if (c.compare(item, tree.data) < 0) {
            // Remove item from the left sub-tree
            RemovalResult result = remove(tree.left, item);
            if (result == null)
                return null;
            tree.left = result.tree;
            result.tree = tree;
            return result;
        } else if (c.compare(item, tree.data) > 0) {
            // Remove item from the right sub-tree
            RemovalResult result = remove(tree.right, item);
            if (result == null)
                return null;
            tree.right = result.tree;
            result.tree = tree;
            return result;
        }
        // This is the node to remove

        // Is it a leaf
        if (tree.left == null && tree.right == null)
            return new RemovalResult(tree, null);

        // Does it have two children
        if (tree.right != null && tree.left != null) {
            RemovalResult result = removeLargest(tree.left);
            BNode<T> newRoot = result.node;
            newRoot.left = result.tree;
            newRoot.right = tree.right;
            tree.left = null;
            tree.right = null;
            return new RemovalResult(tree, newRoot);
        }

        BNode<T> node = tree;
        BNode<T> newTree = tree.right;
        if (tree.left != null)
            newTree = tree.left;

        node.left = null;
        node.right = null;
        return new RemovalResult(node, tree);
    }

    private RemovalResult removeLargest(BNode<T> tree) {
        if (tree == null)
            return null;
        if (tree.right == null) { // This is the largest Node
            BNode<T> newTree = tree.left;
            tree.left = null;
            return new RemovalResult(tree, newTree);
        }
        // Keep searching in right subtree
        RemovalResult result = removeLargest(tree.right);
        tree.right = result.tree;
        result.tree = tree;
        return result;
    }
}