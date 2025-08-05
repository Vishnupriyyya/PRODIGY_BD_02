const { body, param, validationResult } = require('express-validator');

// Validation rules for creating/updating users
const validateUser = [
  body('name')
    .trim()
    .isLength({ min: 2, max: 100 })
    .withMessage('Name must be between 2 and 100 characters')
    .notEmpty()
    .withMessage('Name is required'),
  
  body('email')
    .trim()
    .isEmail()
    .withMessage('Please enter a valid email address')
    .normalizeEmail(),
  
  body('age')
    .isInt({ min: 1, max: 150 })
    .withMessage('Age must be a valid integer between 1 and 150')
];

// Validation for UUID parameter
const validateUUID = [
  param('id')
    .isUUID(4)
    .withMessage('Invalid user ID format')
];

// Middleware to handle validation errors
const handleValidationErrors = (req, res, next) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({
      success: false,
      message: 'Validation failed',
      errors: errors.array().map(error => ({
        field: error.path,
        message: error.msg
      }))
    });
  }
  next();
};

module.exports = {
  validateUser,
  validateUUID,
  handleValidationErrors
}; 