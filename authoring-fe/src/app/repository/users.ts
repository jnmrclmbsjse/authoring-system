import { Injectable } from '@angular/core';
import { HttpClient } from '@infrastructure/http-client';

@Injectable()
export class UsersRepository {
  private client;
  constructor (public http: HttpClient) {
    this.client = http.client;
  }
  
  async createUser(body: object) {
    const { data } = await this.client.post('/users', body);
    const { data: { id } } = data;
    return id;
  }

  async authenticate(body: object) {
    const { data } = await this.client.post('/auth', body);
    const { data: { id } } = data;
    return id;
  }

  async assignCourse({ user, course }) {
    const body = {
      course
    };
    const { data } = await this.client.post(`/users/${user}/courses`, body);
    const { data: { id } } = data;
    return id;
  }

  async getUserDetails(id: number) {
    const { data } = await this.client.get(`/users/${id}`);
    const { data: { details } } = data;
    return details;
  }

  async getAll() {
    const { data } = await this.client.get('/users');
    const { data: { users } } = data;
    return users;
  }
}