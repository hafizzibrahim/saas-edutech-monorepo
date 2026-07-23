const { z } = require('zod');

// Schema for querying materials (GET /api/materials)
const queryMaterialSchema = z.object({
  page: z.coerce.number().int().positive().optional().default(1),
  limit: z.coerce.number().int().positive().optional().default(20),
  search: z.string().optional(),
});

// Note: Body schema for creating material (POST /api/materials) 
// Usually handled manually due to multer parsing and file uploads, 
// but we can validate the text fields.
const createMaterialSchema = z.object({
  title: z.string().min(1, "Title is required"),
  description: z.string().optional(),
  type: z.enum(['game', 'lesson']),
  grade_level: z.string().regex(/^\\d+$/).transform(Number),
  // asset_url will be added by the controller after R2 upload
});

module.exports = {
  queryMaterialSchema,
  createMaterialSchema,
};
