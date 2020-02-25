import { Injectable } from '@angular/core';
import client from '@infrastructure/http-client';

@Injectable()
export class QuizzesRepository {

  async createQuiz(body: object, contentId: string) {
    const { data } = await client.post(`/contents/${contentId}/quizzes`, body);
    const { data: { id } } = data;
    return id;
  }
}