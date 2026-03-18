using Microsoft.VisualStudio.TestTools.UnitTesting;
using Assignment1Serializer;
using Assignment1Test;
using System;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment1UnitTest
{
    [TestClass]
    public class UnitTest1
    {
        [TestMethod]
        public void TestMethod1()
        {
            // Arrange
            Address address = new Address("N1K 1V5");

            Serializer serializer = new Serializer();

            byte[] bytes = serializer.SerializeToXml<Address>(address);

            // Act
            Address deserialized = serializer.DeserializeFromXml<Address>(bytes);
            
            // Assert
            Assert.AreEqual(address.Province, deserialized.Province);
            Assert.AreEqual(address.City, deserialized.City);
            Assert.AreEqual(address.Country, deserialized.Country);
            Assert.AreEqual(address.EntityId, deserialized.EntityId);
            Assert.AreEqual(address.Province, deserialized.Province);
            Assert.AreEqual(address.PostalCode, deserialized.PostalCode);
        }

        [TestMethod]
        public void TestMethod2()
        {
            // Arrange
            Organization organization = new Organization("Microsoft");

            Serializer serializer = new Serializer();

            byte[] bytes = serializer.SerializeToXml(typeof(Organization), organization);

            // Act
            var deserialized = serializer.DeserializeFromXml(typeof(Organization), bytes);

            // Assert
            if (deserialized is Organization result)
            {
                Assert.AreEqual(organization.Id, result.Id);
                Assert.AreEqual(organization.Name, result.Name);
                CollectionAssert.AreEqual(organization.Addresses, result.Addresses);
                CollectionAssert.AreEqual(organization.Identifiers, result.Identifiers);
            } else
            {
                Assert.Fail();
            }
        }

        [TestMethod]
        public void TestMethod3()
        {
            // Arrange
            Patient patient = new Patient("Female", DateTimeOffset.Now);

            Serializer serializer = new Serializer();

            // Act
            byte[] jsonBytes = serializer.SerializeToJson<Patient>(patient);
            Patient jsonDeserialized = serializer.DeserializeFromJson<Patient>(jsonBytes);

            byte[] xmlBytes = serializer.SerializeToXml<Patient>(patient);
            Patient XmlDeserialized = serializer.DeserializeFromXml<Patient>(xmlBytes);

            // Assert
            Assert.AreEqual(patient.FirstName, jsonDeserialized.FirstName);
            Assert.AreEqual(patient.LastName, jsonDeserialized.LastName);
            Assert.AreEqual(patient.MiddleName, jsonDeserialized.MiddleName);
            Assert.AreEqual(patient.DateOfBirth, jsonDeserialized.DateOfBirth);

            Assert.AreEqual(patient.FirstName, XmlDeserialized.FirstName);
            Assert.AreEqual(patient.LastName, XmlDeserialized.LastName);
            Assert.AreEqual(patient.MiddleName, XmlDeserialized.MiddleName);
            Assert.AreEqual(patient.DateOfBirth, XmlDeserialized.DateOfBirth);
        }

        [TestMethod]
        public void TestMethod4()
        {
            // Arrange
            Provider provider = new Provider("Dermatology");

            Serializer serializer = new Serializer();

            byte[] bytes = serializer.SerializeToJson(typeof(Provider), provider);

            // Act
            var deserialized = serializer.DeserializeFromJson(typeof(Provider), bytes);

            // Assert
            if (deserialized is Provider result)
            {
                Assert.AreEqual(provider.FirstName, result.FirstName);
                Assert.AreEqual(provider.LastName, result.LastName);
                Assert.AreEqual(provider.MiddleName, result.MiddleName);
                Assert.AreEqual(provider.Specialty, result.Specialty);
            }
            else
            {
                Assert.Fail();
            }
        }
    }
}
