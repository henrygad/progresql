const { Pool } = require("pg");

const pool = new Pool({
  host: "localhost",
  port: 5432,
  database: "learning_db",
  user: "postgres",
  password: "Henry619@",
});

module.exports = pool;
