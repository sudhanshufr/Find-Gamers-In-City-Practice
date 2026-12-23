import dotenv from "dotenv"
import { z } from "zod"
dotenv.config()

const envSchema = z.object({
    PORT: z.coerce.number().default(5000),

    NODE_ENV: z.enum([
        "development",
        "production",
        "test"
    ]).default("development"),

    DATABASE_URL: z.url({ protocol: /^postgres(ql)?$/ }),

    JWT_SECRET: z.string().min(32),

    CLIENT_URL: z.url(),

})

export const env = envSchema.parse(process.env);