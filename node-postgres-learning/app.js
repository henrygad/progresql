const express = require("express");
const pool = require("./db");
const {
  fetchUsers,
  fetchOneUsers,
  insertUser,
  updateUser,
  deleteUser,
} = require("./db.controler");

const app = express();

app.use(express.json());

app.get("/", (req, res) => {
  res.json({
    message: "API Working",
  });
});

app.get("/users", async (req, res) => {
  try {
    const data = await fetchUsers(pool);
    res.json(data);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Server Error",
    });
  }
});

app.get("/users/:id", async (req, res) => {
  try {
    const { id } = req.params;
    const data = await fetchOneUsers(pool, [id]);
    res.json(data);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Server Error",
    });
  }
});

app.post("/users", async (req, res) => {
  try {
    const { name, email } = req.body;

    const data = await insertUser(pool, [name, email]);

    res.status(201).json(data[0]);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Server Error",
    });
  }
});

app.patch("/users/:id", async (req, res) => {
  try {
    const { id } = req.params;
    const { email } = req.body;

    const data = await updateUser(pool, [email, id]);
    res.json(data[0]);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Server Error",
    });
  }
});

app.delete("/users/:id", async (req, res) => {
  try {
    const { id } = req.params;

    const data = await deleteUser(pool, [id]);

    res.json({
      message: "User deleted",
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Server Error",
    });
  }
});

app.listen(3000, () => {
  console.log("Server running on port 3000");
});
