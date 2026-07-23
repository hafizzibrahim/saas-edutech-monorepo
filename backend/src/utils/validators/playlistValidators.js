const { z } = require('zod');

const createPlaylistSchema = z.object({
  title: z.string().min(1, "Title is required"),
  date: z.string().regex(/^\\d{4}-\\d{2}-\\d{2}$/, "Date must be in YYYY-MM-DD format"),
  material_ids: z.array(z.string().uuid("Invalid material ID")).min(1, "At least one material is required"),
});

module.exports = {
  createPlaylistSchema,
};
