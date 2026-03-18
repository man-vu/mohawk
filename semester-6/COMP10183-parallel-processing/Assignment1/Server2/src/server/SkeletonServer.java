package server;

import java.io.IOException;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class SkeletonServer {
    private static final ConcurrentHashMap<Integer, ClientHandler> clientHandlers = new ConcurrentHashMap<>();
    private volatile static int latestId = 0;
    private static Blackjack blackjack;

    public static void main(String[] args) throws IOException {
        int port = 5000;
//        int maxClients = Integer.parseInt(args[0]);
        int maxClients = 2;
        ServerSocket mySocket = new ServerSocket(port);
        System.out.println("Server Started ....");

        // Need a way to close the server without just killing it.
        blackjack = new Blackjack(maxClients);

        while (clientHandlers.size() < maxClients) {
            System.out.println("Waiting for client on port " + mySocket.getLocalPort() + "...");
            Socket server = mySocket.accept(); // blocking


            ClientHandler handler = new ClientHandler(latestId, server, blackjack);
            clientHandlers.put(latestId, handler);
            latestId += 1;
        }

        blackjack.createGame();
        blackjack.startGame();
        blackjack.setReadyToPlay();
        blackjack.whoseTurn += 1;

        for (Map.Entry<Integer, ClientHandler> x : clientHandlers.entrySet()) {
            Thread t = new Thread(x.getValue());
            t.setName("Player-" + x.getKey());
            t.start();
        }
    }
}
