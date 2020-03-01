import { Component, OnInit } from '@angular/core';
import { Router } from '@angular/router';

import { UsersRepository } from '@repository/users';
import { TokenRepository } from '@repository/token';
import { LocalStorageHelper } from '@app/helpers/localstorage.service';

@Component({
  selector: 'app-dashboard',
  templateUrl: 'login.component.html'
})
export class LoginComponent implements OnInit { 
  public isLoggingIn = false;
  constructor(
    private userRepository: UsersRepository,
    private tokenRepository: TokenRepository,
    private storage: LocalStorageHelper,
    public router: Router
  ) {}

  ngOnInit() {
    this.storage.remove("a-ext-token");
    this.storage.remove("course");
  }

  async onClickLogin(username: string, password: string) {
    this.isLoggingIn = true;
    const data = {
      username,
      password
    };

    try {
      const id = await this.userRepository.authenticate(data);
      const details = await this.userRepository.getUserDetails(id);
      const { info } = details;
      let extra = {};
      if (details.role.toLowerCase() === "teachers") {
        extra = {
          teacherId: info.teacherId
        };
      }

      if (details.role.toLowerCase() === "students") {
        extra = {
          studentId: info.studentId,
          assessed: info.assessed
        };
        this.storage.store("course", info.teacherCourseId);
      }

      const payload = {
        id,
        role: details.role,
        username: details.username,
        extra
      };
      const token = await this.tokenRepository.encode(payload);
      this.storage.store("a-ext-token", token);
      window.location.href = '/dashboard';
    } catch (e) {
      this.isLoggingIn = false;
    }

  }
}
