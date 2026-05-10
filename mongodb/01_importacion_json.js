const { MongoClient } = require('mongodb');
const fs = require('fs');
const path = require('path');

async function migrarTodo() {
    const uri = "mongodb://localhost:27017";
    const client = new MongoClient(uri);

    try {
        await client.connect();
        const db = client.db('RentaHouse_Mongo');

        // Definición de archivos y sus respectivas colecciones.
        const tareas = [
            { archivo: 'propiedades.json', coleccion: 'propiedades' },
            { archivo: 'clientes.json', coleccion: 'clientes' },
            { archivo: 'empleados.json', coleccion: 'empleados' },
            { archivo: 'propietarios.json', coleccion: 'propietarios' }
        ];

        console.log("--- Iniciando Migración ---");

        for (let tarea of tareas) {
            // Construimos la ruta dinámica al archivo JSON.
            const rutaArchivo = path.join(__dirname, tarea.archivo);

            if (fs.existsSync(rutaArchivo)) {
                const contenido = fs.readFileSync(rutaArchivo, 'utf8');
                const datos = JSON.parse(contenido);

                // Limpiamos la colección antes de insertar para evitar duplicados.
                await db.collection(tarea.coleccion).deleteMany({});
                
                const resultado = await db.collection(tarea.coleccion).insertMany(datos);
                console.log(`Colección '${tarea.coleccion}': ${resultado.insertedCount} documentos migrados.`);
            } else {
                console.warn(`Archivo no encontrado: ${tarea.archivo}`);
            }
        }

        console.log("--- Migración Finalizada con Éxito ---");

    } catch (err) {
        console.error("Error durante la migración:", err);
    } finally {
        await client.close();
    }
}

migrarTodo();