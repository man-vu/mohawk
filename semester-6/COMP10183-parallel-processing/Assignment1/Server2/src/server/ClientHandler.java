package server;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.net.Socket;
import java.net.SocketTimeoutException;

class ClientHandler implements Runnable {
    private final int clientId;
    private final Socket socket;
    private final Blackjack blackjack;
    private DataInputStream in;
    private DataOutputStream out;
    private final static Object lock = new Object();

    public ClientHandler(int clientId, Socket socket, Blackjack blackjack) {
        this.clientId = clientId;
        this.socket = socket;
        this.blackjack = blackjack;
        try {
            in = new DataInputStream(socket.getInputStream());
            out = new DataOutputStream(socket.getOutputStream());
        } catch (IOException e) {
            e.printStackTrace();
        }
        System.out.println("Just connected to " + socket.getRemoteSocketAddress());
    }

    public void waitForTurn() {
        synchronized (lock) {
            lock.notifyAll();
            while (clientId != blackjack.whoseTurn) {
                try {

                    lock.wait();
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @Override
    public void run() {
        String line;
        String response = blackjack.getTable(clientId);
        response += "\n....It's not your turn yet....";

        try {
            String finalResponse = response;
            new Thread(() -> {
                try {
                    out.writeUTF(finalResponse);
                    out.flush();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }).start();

            waitForTurn();

            do {
                line = in.readUTF();
                System.out.println("Client " + clientId + " says: " + line);
                response = blackjack.askCard(clientId, line);
                String finalResponse1 = response;
                new Thread(() -> {
                    try {
                        out.writeUTF(finalResponse1);
                        out.flush();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }).start();
                waitForTurn();
            } while (!line.equals("exit"));

            /* Echo back whatever the client writes until the client exits. */

//            out.close();
//            in.close();
            socket.close();

        } catch (SocketTimeoutException s) {
            System.out.println("Socket timed out!");
        } catch (IOException e) {
            e.printStackTrace();
        } finally {
            try {
                out.writeUTF("Thank you for connecting to " + socket.getLocalSocketAddress()
                        + "\nGoodbye!");
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}
