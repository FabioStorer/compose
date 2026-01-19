import { Request, Response } from 'express';
import { AppError } from '../errors/AppError';
import { UserModel } from '../models/example.model';

class ExampleController {
    async helloWorld(req: Request, res: Response) {
        console.log('cid', req.headers.cid);
        return res.send('Hello Typescript');
    }

    testError(req: Request, res: Response) {
        try {
            throw new AppError('Erro padrão', 'APP_INFO', 401);
        } catch (err) {
            throw new AppError('Erro padrão 2', 'APP_INFO', 402, req.body, { cause: err as Error });
        }

        // throw new Error('Teste de erro.');
    }

    async clients(req: Request, res: Response) {
        try {
            const content = await UserModel.findAll();
            return res.json(content);
        } catch (error) {
            throw new AppError('Erro padrão 2', 'APP_INFO', 402, req.body, { cause: error as Error });
        }
    }

    async email(req: Request, res: Response) {
        try {
            const { email } = req.query;

            if (typeof email !== 'string') {
                return res.status(400).json({ message: 'Invalid or missing email' });
            }

            const content = await UserModel.findByEmail(email);
            return res.json(content);
        } catch (error) {
            throw new AppError('Erro padrão 2', 'APP_INFO', 402, req.body, { cause: error as Error });
        }
    }
}

export { ExampleController };
