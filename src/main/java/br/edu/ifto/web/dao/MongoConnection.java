package br.edu.ifto.web.dao;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;

public class MongoConnection {
    private static final String DEFAULT_URI = "mongodb+srv://amandacosta:16amanda@cluster0.rmrvgue.mongodb.net/?appName=Cluster0";
    private static final String DATABASE_NAME = "loja_web_db";

    private static MongoClient mongoClient;

    private MongoConnection() {
    }

    public static synchronized MongoDatabase getDatabase() {
        if (mongoClient == null) {
            String uri = System.getenv("MONGO_URI");
            if (uri == null || uri.isBlank()) {
                uri = DEFAULT_URI;
            }
            mongoClient = MongoClients.create(uri);
        }
        return mongoClient.getDatabase(DATABASE_NAME);
    }
}