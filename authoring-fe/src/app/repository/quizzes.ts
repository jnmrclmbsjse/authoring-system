import { Injectable } from '@angular/core';
import { HttpClient } from '@infrastructure/http-client';

@Injectable()
export class QuizzesRepository {
  private client;
  constructor (public http: HttpClient) {
    this.client = http.client;
  }

  async createQuiz(body: object, contentId: string) {
    const { data } = await this.client.post(`/contents/${contentId}/quizzes`, body);
    const { data: { id } } = data;
    return id;
  }
}