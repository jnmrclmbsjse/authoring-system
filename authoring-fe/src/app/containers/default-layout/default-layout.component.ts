import {Component, OnInit } from '@angular/core';
import { navItems as navAdmin } from '@app/navs/_nav.admin';
import { navItems as navTeacher } from '@app/navs/_nav.teacher';
import { navItems as navStudent } from '@app/navs/_nav.student';
import { LocalStorageHelper } from '@app/helpers/localstorage.service';
import { TokenRepository } from '@repository/token';
import { Router } from '@angular/router';

@Component({
  selector: 'app-dashboard',
  templateUrl: 'default-layout.component.html'
})
export class DefaultLayoutComponent implements OnInit {
  public sidebarMinimized = false;
  public navItems = [];
  public token = null;

  constructor(
    private storage: LocalStorageHelper,
    private tokenRepository: TokenRepository,
    private router: Router
  ) { 
    this.token = this.storage.retrieve('a-ext-token');
  }

  async ngOnInit() {
    const { role, extra } = await this.tokenRepository.decode(this.token);
    if (role.toLowerCase() === "administrator") {
      this.navItems = navAdmin;
    }

    if (role.toLowerCase() === "teachers") {
      this.navItems = navTeacher;
    }

    if (role.toLowerCase() === "students") {
      this.navItems = navStudent;
      const assessed = extra.assessed;
      if (!assessed) {
        this.router.navigate(['/assessments/t']);
      }
    }
  }

  toggleMinimize(e) {
    this.sidebarMinimized = e;
  }
}
