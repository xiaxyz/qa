import { default as mysql } from "mysql2"
class DButils {
    conn;
    constructor() {
        this.connect();
    }
    connect() {
        this.conn = mysql.createConnection({
            host: "localhost",
            port: 3306,
            user: "root",
            password: "root",
            database: "qa",
            multipleStatements: true,
            timezone: "Z"
        });
    }
    execute(strSql, params = []) {
        let p = new Promise((resolve, reject) => {
            this.conn.query(strSql, params, (err, results) => {
                if (err) {
                    reject(err);
                } else {
                    resolve(results);
                }
            });
        });
        return p;
    }
    close() {
        this.conn.end();
    }
}

const dbUtils = new DButils();

export default dbUtils;