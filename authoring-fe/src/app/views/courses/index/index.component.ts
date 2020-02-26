import { Component, OnInit } from '@angular/core';
import { CoursesRepository } from '@app/repository/courses';

@Component({
  templateUrl: 'index.component.html'
})
export class CoursesIndexComponent implements OnInit {
  public courses = [];
  constructor(
    private coursesRepository: CoursesRepository
  ) {}

  async ngOnInit() {
      this.courses = await this.coursesRepository.getAll();
  }
}
