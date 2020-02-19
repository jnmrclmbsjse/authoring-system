import { Component, OnInit } from '@angular/core';
import { UsersRepository } from '@app/repository/users';

@Component({
  templateUrl: 'index.component.html'
})
export class UsersIndexComponent implements OnInit {
  public users = [];
  constructor(
    private userRepository: UsersRepository
  ) { }

  async ngOnInit() {
    this.users = await this.userRepository.getAll();
  }
}
