using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

//I, Man Vu, 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.

#nullable disable

namespace Assignment4.Models
{
    /// <summary>
    /// User model 
    /// </summary>
    public partial class User
    {
        [Key]
        [Required]
        [StringLength(10)]
        public string Username { get; set; }
        [Required]
        public DateTimeOffset ConnectedTime { get; set; }
        public DateTimeOffset? DisconnectedTime { get; set; }

        [ForeignKey(name: "UsernameRef")]
        public ICollection<UserMessage> UserMessages { get; set; }

        public User()
        {
            UserMessages = new HashSet<UserMessage>();
        }

        public User(string username, DateTimeOffset connectedTime)
        {
            Username = username;
            ConnectedTime = connectedTime;
        }

    }
}
