import java.util.ArrayList;
import java.util.HashMap;

public class NodeMap {
    public HashMap<String, ArrayList<TicTacToeNode>> tree;

    public NodeMap(TicTacToeNode root) {
        this.tree = new HashMap<>();
        ArrayList<TicTacToeNode> nodesList = new ArrayList<>();
        nodesList.add(root);
        tree.put(root.toString(), nodesList);
    }

    public void add(TicTacToeNode child) {
        ArrayList<TicTacToeNode> nodesList = tree.get(child.toString());
        if (nodesList == null) {
            nodesList = new ArrayList<>();
        }
        nodesList.add(child);
        tree.put(child.toString(), nodesList);
    }

    public boolean containsKey(TicTacToeNode child) {
        return tree.containsKey(child.toString());
    }
}
