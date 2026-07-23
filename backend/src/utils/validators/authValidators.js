const { z } = require('zod');

const loginSchema = z.object({
  email: z.string().email({ message: "Format email tidak valid" }),
  password: z.string().min(6, { message: "Password minimal 6 karakter" }),
});

const pinLoginSchema = z.object({
  pin: z.string().length(6, { message: "PIN harus tepat 6 karakter" }),
});

module.exports = {
  loginSchema,
  pinLoginSchema,
};
