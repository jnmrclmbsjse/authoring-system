import axios from 'axios';
import { LocalStorageHelper } from '@helpers/localstorage.service';
import { Injectable } from '@angular/core';

@Injectable()
export class HttpClient {
    public client;
    constructor(private storage: LocalStorageHelper) {
        this.client = axios.create({
            baseURL: 'http://localhost:4002/api',
            headers: {'X-Session-Token': storage.retrieve('a-ext-token')}
        });
    }
}