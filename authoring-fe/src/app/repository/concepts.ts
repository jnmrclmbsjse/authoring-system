import { Injectable } from '@angular/core';
import { HttpClient } from '@infrastructure/http-client';

@Injectable()
export class ConceptsRepository {
  private client;
  constructor (public http: HttpClient) {
    this.client = http.client;
  }

  async createConcept(body: object) {
    const { data } = await this.client.post('/concepts', body);
    const { data: { id } } = data;
    return id;
  }

  async getAll(teacherId: number) {
    const { data } = await this.client.get('/concepts', {
        params: {
            teacherId
        }
    });
    const { data: { concepts } } = data;
    return concepts;
  }

  async getConceptDetails(conceptId: number) {
    const { data } = await this.client.get(`/concepts/${conceptId}`);
    const { data: { concept } } = data;
    return concept;
  }
}