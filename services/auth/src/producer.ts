import axios from "axios";
import dotenv from "dotenv";
dotenv.config();

let connected = false;

export const connectKafka = async () => {
  console.log("ℹ️ Kafka disabled — using direct email via utils service");
  connected = true;
};

export const publishToTopic = async (topic: string, message: any) => {
  try {
    const utilsUrl = process.env.UPLOAD_SERVICE || "http://localhost:5001";
    await axios.post(`${utilsUrl}/api/utils/send-mail`, message);
    console.log("✅ Email request sent to utils service");
  } catch (error) {
    console.log("Failed to send email request", error);
  }
};

export const disconnectKafka = async () => {};
