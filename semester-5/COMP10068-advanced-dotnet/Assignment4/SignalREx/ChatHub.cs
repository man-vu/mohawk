using Assignment4.Data;
using Assignment4.Models;
using Microsoft.AspNetCore.SignalR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

//I, Man Vu, 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.

namespace Assignment4
{
    public class ChatHub : Hub
    {
        private readonly AppDbContext dbContext;
        public static ConcurrentDictionary<string, string> CurrentUsers = new ConcurrentDictionary<string, string>();

        /// <summary>
        /// Constructor
        /// </summary>
        /// <param name="context"></param>
        public ChatHub(AppDbContext context)
        {
            dbContext = context;
        }

        /// <summary>
        /// Send Message and update ConnectedTime on conditions:
        /// 1. Username found in the database but not found in the dictionary => Start a new session (add username, update connected time, and add it to the map and do not insert a new user)
        /// 2. Username not found in the database and dictionary => insert a new user and add the user to the current users dictionary
        /// 3. Username found in the database and found in the dictionary => Do nothing; just insert a new message
        /// </summary>
        /// <param name="userName"></param>
        /// <param name="textMessage"></param>
        /// <returns></returns>
        public async Task SendMessage(string userName, string textMessage)
        {
            string errorMessage;
            DateTimeOffset connectedTime = DateTimeOffset.Now;

            // User already exists
            User user = dbContext.Users.Find(userName);

            bool hasLoggedIn = CurrentUsers.Values.Contains(userName);


            if (hasLoggedIn && !CurrentUsers.ContainsKey(Context.ConnectionId)) // 1
            {
                errorMessage = "Username has must be unique since another session is using this username";
                await Clients.Caller.SendAsync("ErrorMessage", errorMessage);
                return;
            }
            else if (user == null) // 2
            {
                if (userName.Length >= 10)
                {
                    errorMessage = "Username must be at most 10 characters";
                    await Clients.Caller.SendAsync("ErrorMessage", errorMessage);
                    return;
                }

                // Insert a new user
                user = new User(userName, connectedTime);

                dbContext.Users.Add(user);

                try
                {
                    dbContext.SaveChanges();
                }
                catch (Exception ex)
                {
                    errorMessage = ex.Message;
                    await Clients.Caller.SendAsync("ErrorMessage", errorMessage);
                    return;
                }
            }

            // Add the user to concurrent dictionary of current users
            bool addedSuccess = CurrentUsers.TryAdd(Context.ConnectionId, userName);

            if (addedSuccess)
            {
                // Send an announcement message
                string announcementMessage = $"{userName} connected {user.ConnectedTime}.";
                await Clients.All.SendAsync("ReceiveMessage", "Admin", connectedTime, announcementMessage);
            }


            // Process message
            if (textMessage.Length >= 140)
            {
                errorMessage = "Message must be at most 140 characters";
                await Clients.Caller.SendAsync("ErrorMessage", errorMessage);
                return;
            }

            UserMessage message = new UserMessage(userName, textMessage, connectedTime);
            dbContext.UserMessages.Add(message);

            try
            {
                dbContext.SaveChanges();
                await Clients.All.SendAsync("ReceiveMessage", userName, message.Timestamp, message.Message);
            }
            catch (Exception ex)
            {
                await Clients.Caller.SendAsync("ErrorMessage", ex.Message);
                return;
            }
        }

        /// <summary>
        /// Load all messages when user arrives on the page
        /// </summary>
        /// <returns></returns>
        public override async Task OnConnectedAsync()
        {
            UserMessage[] userMessages = dbContext.UserMessages.ToArray();

            await Clients.Caller.SendAsync("LoadMessages", userMessages);
        }

        /// <summary>
        /// Remove user from the concurrent mappings
        /// </summary>
        /// <param name="exception"></param>
        /// <returns></returns>
        public override Task OnDisconnectedAsync(Exception exception)
        {
            if (CurrentUsers.ContainsKey(Context.ConnectionId))
            {
                CurrentUsers.TryGetValue(Context.ConnectionId, out string userName);

                User user = dbContext.Users.Find(userName);
                user.DisconnectedTime = DateTimeOffset.Now;

                dbContext.Entry(user).State = EntityState.Modified;
                string announcementMessage = $"{userName} disconnected {user.DisconnectedTime}.";

                try
                {
                    dbContext.SaveChanges();
                    CurrentUsers.Remove(Context.ConnectionId, out string value);
                    Clients.All.SendAsync("ReceiveMessage", "Admin", DateTimeOffset.Now, announcementMessage);
                }
                catch (Exception ex)
                {
                    Clients.Caller.SendAsync("ErrorMessage", ex.Message);
                }
            }

            return base.OnDisconnectedAsync(exception);
        }
    }
}
