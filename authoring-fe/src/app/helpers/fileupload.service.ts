import { Injectable, ElementRef } from '@angular/core';
import { Observable } from 'rxjs';
import client from '@infrastructure/http-client';

@Injectable({
  providedIn: 'root'
})
export class FileUploadService {

  constructor() { }
  
  async postFile(fileToUpload: File) {
    console.log(fileToUpload);
    const formData: FormData = new FormData();
    formData.append('file', fileToUpload, fileToUpload.name);
    let headers = new Headers();
    /** In Angular 5, including the header Content-Type can invalidate your request */
    headers.append('Content-Type', 'multipart/form-data');
    headers.append('Accept', 'application/json');
    const { data } = await client.post('/files', formData, {
      headers
    }); 
    const { data: { filename, success } } = data;

    return filename;
  }
}