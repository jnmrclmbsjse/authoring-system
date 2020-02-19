import { Injectable } from '@angular/core';
import client from '@infrastructure/http-client';

@Injectable()
export class CoursesRepository {

  async createCourse(body: object) {
    const { data } = await client.post('/courses', body);
    const { data: { id } } = data;
    return id;
  }

  async getAll() {
    const { data } = await client.get('/courses');
    const { data: { courses } } = data;
    return courses;
  }
}