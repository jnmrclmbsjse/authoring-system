import { Injectable } from '@angular/core';
import client from '@infrastructure/http-client';

@Injectable()
export class NodesRepository {

  async createNodes(body: object) {
    const { data } = await client.post('/nodes', body);
    const { data: { id } } = data;
    return id;
  }

  async getNodeDetails(id: string) {
    const { data } = await client.get(`/nodes/${id}`);
    const { data: { node } } = data;
    return node;
  }
}