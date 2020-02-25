import { Component } from '@angular/core';
import { Router } from '@angular/router';

import { UsersRepository } from '@repository/users';
import { TokenRepository } from '@repository/token';
import { LocalStorageHelper } from '@app/helpers/localstorage.service';

@Component({
  selector: 'app-dashboard',
  templateUrl: 'login.component.html'
})
export class LoginComponent { 
  public isLoggingIn = false;
  constructor(
    private userRepository: UsersRepository, 
    private tokenRepository: TokenRepository,
    private storage: LocalStorageHelper,
    public router: Router
  ) { }

  async onClickLogin(username: string, password: string) {
    this.isLoggingIn = true;
    const data = {
      username,
      password
    };

    try {
      const id = await this.userRepository.authenticate(data);
      const details = await this.userRepository.getUserDetails(id);

      const payload = {
        id,
        role: details.role,
        username: details.username
      };

      const token = await this.tokenRepository.encode(payload);
      this.storage.store("a-ext-token", token);
      this.router.navigate(['']);
    } catch (e) {
      this.isLoggingIn = false;
    }

  }
}
