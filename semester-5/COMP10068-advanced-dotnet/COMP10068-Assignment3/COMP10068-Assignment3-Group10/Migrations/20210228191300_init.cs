using System;
using Microsoft.EntityFrameworkCore.Migrations;

namespace COMP10068_Assignment3_Group10.Migrations
{
    public partial class init : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "Immunizations",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreationTime = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false, defaultValueSql: "SYSDATETIMEOFFSET()"),
                    OfficialName = table.Column<string>(type: "nvarchar(128)", maxLength: 128, nullable: false),
                    TradeName = table.Column<string>(type: "nvarchar(128)", maxLength: 128, nullable: true),
                    LotNumber = table.Column<string>(type: "nvarchar(255)", maxLength: 255, nullable: false),
                    ExpirationDate = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    UpdatedTime = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false, defaultValueSql: "SYSDATETIMEOFFSET()")
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Immunizations", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "Organizations",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreationTime = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false, defaultValueSql: "SYSDATETIMEOFFSET()"),
                    Name = table.Column<string>(type: "nvarchar(256)", maxLength: 256, nullable: false),
                    Type = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Address = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Organizations", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "Patients",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreationTime = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false, defaultValueSql: "SYSDATETIMEOFFSET()"),
                    FirstName = table.Column<string>(type: "nvarchar(128)", maxLength: 128, nullable: false),
                    LastName = table.Column<string>(type: "nvarchar(128)", maxLength: 128, nullable: false),
                    DateOfBirth = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Patients", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "Providers",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreationTime = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false, defaultValueSql: "SYSDATETIMEOFFSET()"),
                    FirstName = table.Column<string>(type: "nvarchar(128)", maxLength: 128, nullable: false),
                    LastName = table.Column<string>(type: "nvarchar(128)", maxLength: 128, nullable: false),
                    LicenseNumber = table.Column<int>(type: "int", nullable: false),
                    Address = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Providers", x => x.Id);
                });

            // Trigger to handle CreationTime and UpdatedTime for Immunizations table that will reset these two fields when the row is updated
            migrationBuilder.Sql("CREATE TRIGGER dbo.SetUpdatedTimeAndCreationTimeImmunizations ON dbo.Immunizations AFTER UPDATE AS BEGIN IF NOT UPDATE(UpdatedTime) BEGIN UPDATE new SET UpdatedTime = CURRENT_TIMESTAMP, CreationTime = d.CreationTime FROM Immunizations new INNER JOIN inserted i ON new.id = i.id INNER JOIN deleted d ON new.id = d.id END END");

            // Trigger to handle CreationTime for Organizations table that will reset the field when the row is updated
            migrationBuilder.Sql("CREATE TRIGGER dbo.SetCreationTimeOrganizations ON dbo.Organizations AFTER UPDATE AS BEGIN IF NOT UPDATE(CreationTime) BEGIN UPDATE new SET CreationTime = d.CreationTime FROM Organizations new INNER JOIN deleted d ON new.id = d.id END END");

            // Trigger to handle CreationTime for Provider table that will reset the field when the row is updated
            migrationBuilder.Sql("CREATE TRIGGER dbo.SetCreationTimeProviders ON dbo.Providers AFTER UPDATE AS BEGIN IF NOT UPDATE(CreationTime) BEGIN UPDATE new SET CreationTime = d.CreationTime FROM Providers new INNER JOIN deleted d ON new.id = d.id END END");

            // Trigger to handle CreationTime for Patient table that will reset the field when the row is updated
            migrationBuilder.Sql("CREATE TRIGGER dbo.SetCreationTimePatient ON dbo.Patients AFTER UPDATE AS BEGIN IF NOT UPDATE(CreationTime) BEGIN UPDATE new SET CreationTime = d.CreationTime FROM Patients new INNER JOIN deleted d ON new.id = d.id END END");
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "Immunizations");

            migrationBuilder.DropTable(
                name: "Organizations");

            migrationBuilder.DropTable(
                name: "Patients");

            migrationBuilder.DropTable(
                name: "Providers");
        }
    }
}
