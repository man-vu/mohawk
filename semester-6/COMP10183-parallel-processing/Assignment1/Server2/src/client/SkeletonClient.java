/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package client;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;
import java.util.Scanner;

/**
 * @author Pham Van Phuc
 */
public class SkeletonClient
{
    public static void main(String [] args)
    {
        String serverName = "127.0.0.1";
        int port = 5000;
        Scanner keyboard = new Scanner(System.in);
        String typing = "firstmessage";
        try
        {
            Socket client = new Socket(serverName, port);
            System.out.println("Just connected to " + client.getRemoteSocketAddress());
            OutputStream outToServer = client.getOutputStream();
            DataOutputStream out = new DataOutputStream(outToServer);
            out.writeUTF("Hello from " + client.getLocalSocketAddress());
            InputStream inFromServer = client.getInputStream();
            DataInputStream in = new DataInputStream(inFromServer);
            System.out.println("Server says " + in.readUTF());
            while(!typing.equals("exit")){
                typing = keyboard.nextLine();
                out.writeUTF(typing);
                out.flush();
                try{
                    Thread.sleep(1000);
                }catch(InterruptedException ie){
                    System.err.print(ie);
                }
                if(in.available() > 0){
                    System.out.println("Server replies " + in.readUTF());
                }
            }
            out.writeUTF("exit");
            out.close();
            in.close();
            client.close();
        }catch(IOException e)
        {
            e.printStackTrace();
        }
    }
}
