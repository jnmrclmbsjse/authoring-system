import { Injectable } from '@angular/core';
import client from '@infrastructure/http-client';

@Injectable()
export class RolesRepository {

  async getAll() {
    const { data } = await client.get('/roles');
    const { data: { roles } } = data;
    return roles;
  }
}