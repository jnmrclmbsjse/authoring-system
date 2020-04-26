import { Injectable } from '@angular/core';
import { HttpClient } from '@infrastructure/http-client';

@Injectable()
export class LogsRepository {
  private client;
  constructor (public http: HttpClient) {
    this.client = http.client;
  }

  async getAll() {
    const { data } = await this.client.get(`/logs`);
    const { data: { logs } } = data;
    return logs;
  }
}