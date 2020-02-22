import { Injectable } from '@angular/core';
import client from '@infrastructure/http-client';

@Injectable()
export class ConceptsRepository {

  async createConcept(body: object) {
    const { data } = await client.post('/concepts', body);
    const { data: { id } } = data;
    return id;
  }

  async getAll(teacherId: number) {
    const { data } = await client.get('/concepts', {
        params: {
            teacherId
        }
    });
    const { data: { concepts } } = data;
    return concepts;
  }

  async getConceptDetails(conceptId: number) {
    const { data } = await client.get(`/concepts/${conceptId}`);
    const { data: { concept } } = data;
    return concept;
  }
}