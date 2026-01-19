import { User } from '../interfaces/example.interface';
import { database } from '../database/database';
import { QueryResultRow } from 'pg';

export const UserModel = {
    async create(user: User): Promise<User | null> {
        const sql = `
      INSERT INTO techskills.clientes
      (name, cpf, email, data_nasc, data_cadastro,
       user_initial_role, user_current_role)
      VALUES ($1,$2,$3,$4,$5)
      RETURNING *
    `;

        const values = [
            user.name,
            user.cpf,
            user.email,
            user.data_nasc,
            user.data_cadastro
        ];

        const result = await database.query(sql, values);

        if (!result.status) {
            console.error(result.error);
            return null;
        }

        return result.data[0] as User;
    },

    async findByEmail(email: string): Promise<User | null> {
        const sql = 'SELECT * FROM techskills.clientes WHERE email = $1';
        const result = await database.query(sql, [email]);

        if (!result.status) {
            console.error(result.error);
            return null;
        }

        if (!result.data.length) return null;
        return result.data[0] as User;
    },

    async findByCPF(cpf: string): Promise<User | null> {
        const sql = 'SELECT * FROM techskills.clientes WHERE cpf = $1';
        const result = await database.query(sql, [cpf]);

        if (!result.status) {
            console.error(result.error);
            return null;
        }

        if (!result.data.length) return null;
        return result.data[0] as User;
    },

    async findAll(): Promise<QueryResultRow | null> {
        const sql = 'SELECT * FROM techskills.clientes';
        const result = await database.query(sql);
        return result;
    }
};