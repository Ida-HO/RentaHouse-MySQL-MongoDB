const { MongoClient } = require('mongodb');

async function main() {
    const uri = "mongodb://localhost:27017";
    const client = new MongoClient(uri);

    try {
        await client.connect();
        const db = client.db('RentaHouse_Mongo');

        console.log("--- RESULTADOS DE VALIDACIÓN MIGRACIÓN ---");

        // 1. Conteo Total de Propiedades
        const total = await db.collection('propiedades').countDocuments();
        console.log(`\n1. Total Propiedades: ${total}`);

        // 2. Propiedades en 'Santiago (Centro)'
        const santiago = await db.collection('propiedades').find({ 
            "comuna": "Santiago (Centro)" 
        }).project({ nro_propiedad: 1, direccion: 1, comuna: 1, _id: 0 }).toArray();
        
        console.log("\n2. Resultados en Santiago (Centro):");
        console.table(santiago);

        // 3. Clientes con Estado Civil 'Viudo'
        const viudos = await db.collection('clientes').find({ 
            "estado_civil": "Viudo" 
        }).project({ nombre_cli: 1, appaterno_cli: 1, estado_civil: 1, _id: 0 }).toArray();

        console.log("\n3. Clientes Viudos:");
        console.table(viudos);

    } finally {
        await client.close();
    }
}
main().catch(console.error);