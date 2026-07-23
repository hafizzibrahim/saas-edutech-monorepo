const validateRequest = (schema, property = 'body') => {
  return (req, res, next) => {
    try {
      const parsedData = schema.parse(req[property]);
      // Update the request object with parsed (and possibly transformed) data
      req[property] = parsedData;
      next();
    } catch (error) {
      // Pass the zod error to the global error handler
      next(error);
    }
  };
};

module.exports = validateRequest;
