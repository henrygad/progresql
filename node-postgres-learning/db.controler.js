export async function insertUser(pool, params = []) {
  try {
    const result = await pool.query(
      `
        INSERT INTO users(name, email)
        VALUES($1, $2)
        RETURNING *
    `,
      params,
    );

    return result.rows;
  } catch (error) {
    console.error(error);
  } finally {
    // await pool.end();
  }
}

export async function updateUser(pool, params) {
  try {
    const result = await pool.query(
      `
              UPDATE users
              SET email = $1
              WHERE id = $2
              RETURNING *        
            `,
      params,
    );
    return result.rows;
  } catch (error) {
    console.log(error);
  }
}

export async function deleteUser(pool, params) {
  try {
    const result = await pool.query(
      `
                DELETE FROM users
                WHERE id = $1
                RETURNING *
            `,
      params,
    );
    return result.rows;
  } catch (error) {
    console.log(error);
  }
}

export async function fetchOneUsers(pool, params) {
  try {
    const result = await pool.query(
      `
            SELECT * 
            FROM users
            WHERE id = $1
            `,
      params,
    );

    return result.rows;
  } catch (error) {
    console.log(error);
  }
}

export async function fetchUsers(pool) {
  try {
    const result = await pool.query("SELECT * FROM users");

    return result.rows;
  } catch (error) {
    console.error(error);
  }
}
