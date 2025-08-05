const express = require('express');
const router = express.Router();
const { validateUser, validateUUID, handleValidationErrors } = require('../middleware/validation');
const {
  createUser,
  getAllUsers,
  getUserById,
  updateUser,
  deleteUser
} = require('../controllers/userController-sqlite');

// Create User - POST /users
router.post('/', validateUser, handleValidationErrors, createUser);

// Get All Users - GET /users
router.get('/', getAllUsers);

// Get Single User - GET /users/:id
router.get('/:id', validateUUID, handleValidationErrors, getUserById);

// Update User - PUT /users/:id
router.put('/:id', validateUUID, validateUser, handleValidationErrors, updateUser);

// Delete User - DELETE /users/:id
router.delete('/:id', validateUUID, handleValidationErrors, deleteUser);

module.exports = router; 