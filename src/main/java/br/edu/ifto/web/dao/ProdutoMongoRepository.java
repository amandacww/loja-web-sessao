package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Produto;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Sorts;
import org.bson.Document;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class ProdutoMongoRepository {
    private final MongoCollection<Document> collection;

    public ProdutoMongoRepository() {
        MongoDatabase database = MongoConnection.getDatabase();
        this.collection = database.getCollection("produtos");
        inicializarProdutosSeVazio();
    }

    private void inicializarProdutosSeVazio() {
        if (collection.countDocuments() == 0) {
            List<Document> iniciais = Arrays.asList(
                    toDocument(new Produto(1, "Notebook", "Notebook para trabalho e estudos.", 3500.00, "💻")),
                    toDocument(new Produto(2, "Mouse", "Mouse óptico USB.", 80.00, "🖱️")),
                    toDocument(new Produto(3, "Teclado Mecânico", "Teclado mecânico para produtividade.", 250.00, "⌨️")),
                    toDocument(new Produto(4, "Monitor", "Monitor para estação de trabalho.", 1200.00, "🖥️")),
                    toDocument(new Produto(5, "Headset", "Headset para aulas e reuniões.", 180.00, "🎧"))
            );
            collection.insertMany(iniciais);
        }
    }

    public List<Produto> listarTodos() {
        List<Produto> produtos = new ArrayList<>();
        for (Document doc : collection.find().sort(Sorts.ascending("id"))) {
            produtos.add(fromDocument(doc));
        }
        return produtos;
    }

    public Produto buscarPorId(int id) {
        Document doc = collection.find(Filters.eq("id", id)).first();
        return doc != null ? fromDocument(doc) : null;
    }

    private Document toDocument(Produto p) {
        return new Document("id", p.getId())
                .append("nome", p.getNome())
                .append("descricao", p.getDescricao())
                .append("preco", p.getPreco())
                .append("icone", p.getIcone());
    }

    private Produto fromDocument(Document doc) {
        int id = doc.getInteger("id", 0);
        String nome = doc.getString("nome");
        String descricao = doc.getString("descricao");
        Number precoNum = doc.get("preco", Number.class);
        double preco = precoNum != null ? precoNum.doubleValue() : 0.0;
        String icone = doc.getString("icone");
        return new Produto(id, nome, descricao, preco, icone != null ? icone : "📦");
    }
}