import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';

// Import Containers
import { DefaultLayoutComponent } from '@containers/index';

import { LoginComponent } from '@views/login/login.component';

export const routes: Routes = [{
    path: '',
    redirectTo: 'dashboard',
    pathMatch: 'full',
  },
  {
    path: 'login',
    component: LoginComponent,
    data: {
      title: 'Login Page'
    }
  },
  {
    path: '',
    component: DefaultLayoutComponent,
    data: {
      title: 'Dashboard'
    },
    children: [{
        path: 'students',
        loadChildren: () => import('@views/students/students.module').then(m => m.StudentsModule)
      },
      {
        path: 'users',
        loadChildren: () => import('@views/users/users.module').then(m => m.UsersModule)
      },
      {
        path: 'habits',
        loadChildren: () => import('@views/habits/habits.module').then(m => m.HabitsModule)
      },
      {
        path: 'interims',
        loadChildren: () => import('@views/interims/interims.module').then(m => m.InterimsModule)
      },
      {
        path: 'courses',
        loadChildren: () => import('@views/courses/courses.module').then(m => m.CoursesModule)
      },
      {
        path: 'achievements',
        loadChildren: () => import('@views/achievements/achievements.module').then(m => m.AchievementsModule)
      },
      {
        path: 'concepts',
        loadChildren: () => import('@views/concepts/concepts.module').then(m => m.ConceptsModule)
      },
      {
        path: 'semesters',
        loadChildren: () => import('@views/semesters/semesters.module').then(m => m.SemestersModule)
      },
      {
        path: 'assessments',
        loadChildren: () => import('@views/assessments/assessments.module').then(m => m.AssessmentsModule)
      },
      {
        path: 'results',
        loadChildren: () => import('@views/results/results.module').then(m => m.ResultsModule)
      },
      {
        path: 'base',
        loadChildren: () => import('@views/base/base.module').then(m => m.BaseModule)
      },
      {
        path: 'buttons',
        loadChildren: () => import('@views/buttons/buttons.module').then(m => m.ButtonsModule)
      },
      {
        path: 'charts',
        loadChildren: () => import('@views/chartjs/chartjs.module').then(m => m.ChartJSModule)
      },
      {
        path: 'dashboard',
        loadChildren: () => import('@views/dashboard/dashboard.module').then(m => m.DashboardModule)
      },
      {
        path: 'icons',
        loadChildren: () => import('@views/icons/icons.module').then(m => m.IconsModule)
      },
      {
        path: 'notifications',
        loadChildren: () => import('@views/notifications/notifications.module').then(m => m.NotificationsModule)
      },
      {
        path: 'theme',
        loadChildren: () => import('@views/theme/theme.module').then(m => m.ThemeModule)
      },
      {
        path: 'widgets',
        loadChildren: () => import('@views/widgets/widgets.module').then(m => m.WidgetsModule)
      }
    ]
  },
];

@NgModule({
  imports: [ RouterModule.forRoot(routes) ],
  exports: [ RouterModule ]
})
export class AppRoutingModule {}
