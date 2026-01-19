import { Router } from 'express';
import { ExampleController } from '../controllers/example.controllers';

const exampleRoutes: Router = Router();

const exampleController = new ExampleController();

exampleRoutes.get('/hello-world', exampleController.helloWorld);
exampleRoutes.get('/test-error', exampleController.testError);
exampleRoutes.get('/clientes', exampleController.clients);
exampleRoutes.get('/email', exampleController.email);

export { exampleRoutes };
