import {Component, OnInit } from '@angular/core';
import { navItems as navAdmin } from '@app/navs/_nav.admin';
import { navItems as navTeacher } from '@app/navs/_nav.teacher';
import { navItems as navStudent } from '@app/navs/_nav.student';
import { LocalStorageHelper } from '@app/helpers/localstorage.service';
import { TokenRepository } from '@repository/token';

@Component({
  selector: 'app-dashboard',
  templateUrl: 'default-layout.component.html'
})
export class DefaultLayoutComponent implements OnInit {
  public sidebarMinimized = false;
      "@views/*": ["./src/app/views/*"]
  public navItems = [];
  public token = null;

  constructor(
    private storage: LocalStorageHelper,
    private tokenRepository: TokenRepository
  ) { 
    this.token = this.storage.retrieve('a-ext-token');
  }

  async ngOnInit() {
    const { role } = await this.tokenRepository.decode(this.token);
    if (role.toLowerCase() === "administrator") {
      this.navItems = navAdmin;
    }

    if (role.toLowerCase() === "teachers") {
      this.navItems = navTeacher;
    }

    if (role.toLowerCase() === "students") {
      this.navItems = navStudent;
    }
  }

  toggleMinimize(e) {
    this.sidebarMinimized = e;
  }
}
