using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;
using IndexAttribute = Microsoft.EntityFrameworkCore.IndexAttribute;

//I, Man Vu, 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.

#nullable disable

namespace Assignment4.Models
{
    /// <summary>
    /// /// User message model
    /// </summary>
    public partial class UserMessage
    {
        public UserMessage(string usernameRef, string message, DateTimeOffset timestamp)
        {
            Id = Guid.NewGuid();
            UsernameRef = usernameRef;
            Message = message;
            Timestamp = timestamp;
        }

        [Key]
        [Required]
        public Guid Id { get; set; }


        public string UsernameRef { get; set; }
        [Required]
        [StringLength(140)]
        public string Message { get; set; }
        [Required]
        public DateTimeOffset Timestamp { get; set; }
    }
}
