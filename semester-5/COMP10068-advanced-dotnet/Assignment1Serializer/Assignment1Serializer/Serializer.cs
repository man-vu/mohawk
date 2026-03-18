using Newtonsoft.Json;
using System;
using System.Reflection;
using System.IO;
using System.Text;
using System.Xml;
using System.Xml.Serialization;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment1Serializer
{
    /// <summary>
    /// Class for JSON and XML serialization and deserialization
    /// </summary>
    public class Serializer
    {
        /// <summary>
        /// Constructor Serializer class
        /// </summary>
        public Serializer()
        {

        }

        /// <summary>
        /// Deserialize object from an array of bytes with type parameter
        /// </summary>
        /// <param name="type"></param>
        /// <param name="instance"></param>
        /// <returns></returns>
        public object DeserializeFromJson(Type type, byte[] instance)
        {
            string str = Encoding.UTF8.GetString(instance);

            object deserialized = JsonConvert.DeserializeObject(str, type);

            if (deserialized.GetType().Assembly == type.Assembly)
            {
                return Convert.ChangeType(deserialized, type);
            }
            else
            {
                return null;
            }
        }

        /// <summary>
        /// Deserialize object from an array of bytes
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="instance"></param>
        /// <returns></returns>
        public T DeserializeFromJson<T>(byte[] instance)
        {
            string str = Encoding.UTF8.GetString(instance);
            return JsonConvert.DeserializeObject<T>(str);
        }

        /// <summary>
        /// Deserialize XML object from an array of bytes with type parameter
        /// </summary>
        /// <param name="type"></param>
        /// <param name="instance"></param>
        /// <returns></returns>
        public object DeserializeFromXml(Type type, byte[] instance)
        {
            var serializer = new XmlSerializer(type);

            using (MemoryStream memoryStream = new MemoryStream(instance))
            {
                using (XmlReader xmlReader = XmlReader.Create(memoryStream))
                {
                    object deserialized = serializer.Deserialize(xmlReader);

                    if (deserialized.GetType().Assembly == type.Assembly)
                    {
                        return Convert.ChangeType(deserialized, type);
                    } else
                    {
                        return null;
                    }
                }
            }
        }

        /// <summary>
        /// Deserialize XML object from an array of bytes
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="instance"></param>
        /// <returns></returns>
        public T DeserializeFromXml<T>(byte[] instance)
        {
            var serializer = new XmlSerializer(typeof(T));

            using (MemoryStream memoryStream = new MemoryStream(instance))
            {
                using (XmlReader xmlReader = XmlReader.Create(memoryStream))
                {
                    return (T)serializer.Deserialize(xmlReader);
                }
            }
        }

        /// <summary>
        /// Serialize object to JSON with type parameter and return an array of bytes 
        /// </summary>
        /// <param name="type"></param>
        /// <param name="instance"></param>
        /// <returns></returns>
        public byte[] SerializeToJson(Type type, object instance)
        {
            var jsonSerializerSettings = new JsonSerializerSettings();
            string serializedJson = JsonConvert.SerializeObject(instance, type, jsonSerializerSettings);
            return Encoding.UTF8.GetBytes(serializedJson);
        }

        /// <summary>
        /// Serialize object to JSON and return an array of bytes 
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="instance"></param>
        /// <returns></returns>
        public byte[] SerializeToJson<T>(object instance)
        {
            string serializedJson = JsonConvert.SerializeObject(instance);
            return Encoding.UTF8.GetBytes(serializedJson);
        }

        /// <summary>
        /// Serialize object to XML with type parameter and return an array of bytes 
        /// </summary>
        /// <param name="type"></param>
        /// <param name="instance"></param>
        /// <returns></returns>
        public byte[] SerializeToXml(Type type, object instance)
        {
            var serializer = new XmlSerializer(type);

            using (MemoryStream memoryStream = new MemoryStream())
            {
                serializer.Serialize(memoryStream, instance);
                return memoryStream.ToArray();
            }
        }

        /// <summary>
        /// Serialize object to XML and return an array of bytes 
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="instance"></param>
        /// <returns></returns>
        public byte[] SerializeToXml<T>(object instance)
        {
            var serializer = new XmlSerializer(typeof(T));

            using (MemoryStream memoryStream = new MemoryStream())
            {
                serializer.Serialize(memoryStream, instance);
                return memoryStream.ToArray();
            }
        }
    }
}
