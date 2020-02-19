import { Injectable } from '@angular/core';
import client from '@infrastructure/http-client';

@Injectable()
export class TokenRepository {

  async encode(body: object) {
    const { data } = await client.post('/token', body);
    const { data: { token } } = data;
    return token;
  }

  async decode(token: string) {
    const { data } = await client.get(`/token`, {
        params: {
            token
        }
    });
    const { data: { payload } } = data;
    return payload;
  }
}