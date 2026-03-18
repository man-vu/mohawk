using Assignment4;
using Assignment4.Data;
using Assignment4.Models;
using Microsoft.AspNetCore.SignalR;
using Microsoft.EntityFrameworkCore;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using Moq;
using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Threading.Tasks;

namespace Assignment4Test
{
    /// <summary>
    /// This unit test uses moq 
    /// </summary>
    [TestClass]
    public class UnitTest1
    {
        private AppDbContext context;
        private Mock<HubCallerContext> mockContext = new Mock<HubCallerContext>();
        private Mock<IHubCallerClients> mockClients = new Mock<IHubCallerClients>();
        private Mock<IClientProxy> mockClientProxy = new Mock<IClientProxy>();
        ChatHub chatHub;

        private List<Guid> clientIds = new List<Guid>() { Guid.NewGuid() };
        private readonly List<User> users = new List<User>()
        {
                new User
                {
                    Username = "test1",
                    ConnectedTime = DateTimeOffset.Now,
                },
                new User
                {
                    Username = "test2",
                    ConnectedTime = DateTimeOffset.Now.AddMinutes(-5),
                    DisconnectedTime = DateTimeOffset.Now.AddMinutes(5)
                },
                new User
                {
                    Username = "test3",
                    ConnectedTime = DateTimeOffset.Now.AddMinutes(-7),
                    DisconnectedTime = DateTimeOffset.Now.AddMinutes(7)
                }
        };
        private readonly List<UserMessage> userMessages = new List<UserMessage>()
        {
            new UserMessage("test1", "Thiswerwewerr isewrw aer test message 3", DateTimeOffset.Now.AddMinutes(-5)),
                new UserMessage("test3", "Thiwerwwers is awer terewrst mewerssage 3", DateTimeOffset.Now.AddMinutes(-5)),
                new UserMessage("test2", "Thewreis is rwerewra testwerew message 3", DateTimeOffset.Now.AddMinutes(-5)),
                new UserMessage("test2", "Thiwerse is a rew message 3", DateTimeOffset.Now.AddMinutes(-5)),
                new UserMessage("test2", "Thwerwerewris is aerwerew test message 3", DateTimeOffset.Now.AddMinutes(-5)),
                new UserMessage("test3", "Thiswer is a test rwermessage 3", DateTimeOffset.Now.AddMinutes(-5))
        };

        /// <summary>
        /// Setup mock for each test case
        /// </summary>
        [TestInitialize]
        public void Setup()
        {
            mockClients.Setup(client => client.All).Returns(mockClientProxy.Object);
            mockClients.Setup(client => client.Caller).Returns(mockClientProxy.Object);
            mockContext.Setup(context => context.ConnectionId).Returns(clientIds[0].ToString);

            chatHub = new ChatHub(context)
            {
                Clients = mockClients.Object,
                Context = mockContext.Object
            };
        }

        /// <summary>
        /// Constructor for unit test
        /// </summary>
        public UnitTest1()
        {
            // Set options to use in memory database
            var options = new DbContextOptionsBuilder<AppDbContext>().UseInMemoryDatabase(databaseName: "Chatroom_tests").Options;

            // Create context using options
            context = new AppDbContext(options);

            context.Users.AddRange(users);
            context.UserMessages.AddRange(userMessages);
            context.SaveChanges();
        }

        /// <summary>
        /// Existing username and valid usermessage, verify no new user is created and message is sent to everybody
        /// </summary>
        /// <returns></returns>
        [TestMethod]
        
        public async Task ExistingUser_PostMessage_MessageAdded_NoNewUserCreated()
        {
            await chatHub.SendMessage("test1", "test message");
            

            int userCount = await context.Users.CountAsync();
            int messageCount = await context.UserMessages.CountAsync();
            UserMessage newMessage = await context.UserMessages.LastOrDefaultAsync();

            Assert.AreEqual("test1", newMessage.UsernameRef);
            Assert.AreEqual("test message", newMessage.Message);
            Assert.AreEqual(3, userCount);
            Assert.AreEqual(7, messageCount);
            mockClients.Verify(clients => clients.All, Times.Exactly(2));
        }

        /// <summary>
        /// Valid username and message, verify a new user and a new message is created and message is sent to everybody
        /// </summary>
        /// <returns></returns>
        [TestMethod]
        public async Task NewUser_PostMessage_MessageAdded_NewUserCreated()
        {
            await chatHub.SendMessage("test4", "test message");


            int userCount = await context.Users.CountAsync();
            int messageCount = await context.UserMessages.CountAsync();
            UserMessage newMessage = await context.UserMessages.LastOrDefaultAsync();

            Assert.AreEqual("test4", newMessage.UsernameRef);
            Assert.AreEqual("test message", newMessage.Message);

            Assert.AreEqual(4, userCount);
            Assert.AreEqual(7, messageCount);
            mockClients.Verify(clients => clients.All, Times.Exactly(2));
        }

        /// <summary>
        /// When a username is more than 10 characters, verify that one message is sent to the caller and no new user or new message is created
        /// </summary>
        /// <returns></returns>
        [TestMethod]
        public async Task NewUser_UsernameMoreThan10Characters_NoNewUserCreatedAndNoMessageAdded()
        {
            await chatHub.SendMessage("1234567890123456789", "test message");


            int userCount = await context.Users.CountAsync();
            int messageCount = await context.UserMessages.CountAsync();

            Assert.AreEqual(3, userCount);
            Assert.AreEqual(6, messageCount);
            mockClients.Verify(clients => clients.Caller, Times.Once);
        }

        /// <summary>
        /// When a user disconnects, verify that one message is sent to everybody and disconnected time of the user is updated
        /// </summary>
        /// <returns></returns>
        [TestMethod]
        public async Task User_Disconnected_VerifyMessageSentToAllClientsAndDisconnectedTimeIsUpdated()
        {
            ChatHub.CurrentUsers.TryAdd(clientIds[0].ToString(), "test3");


            DateTimeOffset disconnectedTime = (DateTimeOffset)(users[2].DisconnectedTime ?? null);

            await chatHub.OnDisconnectedAsync(null);

           
            Assert.AreEqual(0, ChatHub.CurrentUsers.Count);
            Assert.AreNotEqual(disconnectedTime, context.Users.Find("test3").DisconnectedTime);
            mockClients.Verify(clients => clients.All, Times.Once);
        }

        /// <summary>
        /// Ensure database is reset after each test
        /// </summary>
        [TestCleanup]
        public void TearDown()
        {
            ChatHub.CurrentUsers = new ConcurrentDictionary<string, string>();
            context.Database.EnsureDeleted();
        }
    }
}
