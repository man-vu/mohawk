package finalexam;

import java.util.Comparator;

public class ExamBTree<T> {

    private class BNode<T> {

        T value;
        BNode<T> left, right;

        BNode(T val, BNode<T> leftChild, BNode<T> rightChild) {
            value = val;
            left = leftChild;
            right = rightChild;
        }

        BNode(T val) {
            this(val, null, null);
        }
    }

    private BNode root;
    private Comparator comp;
    private int depth;
    private int maxDepth;

    public ExamBTree(Comparator<T> c) {
        root = null;
        comp = c;
        maxDepth = 0;
    }

    public void add(T value) {
        if (root == null) {
            root = new BNode(value);
        } else {
            add(root, new BNode(value));
        }
    }

    private void add(BNode<T> tree, BNode<T> newNode) {
        if (comp.compare(tree.value, newNode.value) > 0) {
            if (tree.left == null) {
                tree.left = newNode;
            } else {
                add(tree.left, newNode);
            }
        } else {
            if (tree.right == null) {
                tree.right = newNode;
            } else {
                add(tree.right, newNode);
            }
        }
    }

    public int maxDepth() {
        return maxDepth(root);
    }

    private int maxDepth(BNode<T> root) {
        if (root == null) {
            return 0;
        }
        if (root.left == null && root.right == null) {
            return 1;
        } else {
            int l = maxDepth(root.left);
            int r = maxDepth(root.right);
            return (1 + ((l > r) ? l : r));

        }
    }

    public T minimum() {
        if (root == null)
            return null;
        return (T) minimum(root);
    }

    private T minimum(BNode<T> tree) {
        if (tree.left != null)
            return minimum(tree.left);
        return tree.value;
    }

    public boolean contains(T value) {
        return contains(root, value);
    }

    private boolean contains(BNode<T> tree, T value) {
        if (tree == null)
            return false;
        if (tree.value.equals(value))
            return true;
        if (comp.compare(tree.value, value) > 0) {
            if (tree.left == null) {
                return false;
            } else {
                return contains(tree.left, value);
            }
        } else {
            if (tree.right == null) {
                return false;
            } else {
                return contains(tree.right, value);
            }
        }
    }

    public boolean isBalanced() {
        return isBalanced(root);
    }

    /**
     * This method checks if the difference between the height of left tree and right tree is <= 1
     *
     * @param tree
     * @return
     */
    private boolean isBalanced(BNode<T> tree) {
        if (tree == null) {
            return true;
        } else return isBalanced(tree.left) && isBalanced(tree.right)
                && getDepth(tree.left) - getDepth(tree.right) >= -1
                && getDepth(tree.left) - getDepth(tree.right) <= 1;
    }

    /**
     * This method gets the depth of a tree
     *
     * @param tree
     * @return
     */
    private int getDepth(BNode<T> tree) {
        if (tree == null) {
            return 0;
        } else return 1 + (getDepth(tree.left) > getDepth(tree.right)
                ? getDepth(tree.left) : getDepth(tree.right));
    }
}
