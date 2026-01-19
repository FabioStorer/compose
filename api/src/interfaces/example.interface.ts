export interface User {
  id?: number;
  name: string;
  cpf: string;
  email: string;
  data_nasc: Date;
  data_cadastro?: Date;
}