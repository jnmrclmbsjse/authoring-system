import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';

import { AssessmentsCreateComponent } from '@views/assessments/create/create.component';

const routes: Routes = [{
  path: '',
  data: {
    title: 'Semesters'
  },
  children: [{
    path: 'c',
    component: AssessmentsCreateComponent,
    data: {
      title: 'Create Assessment'
    }
  }]
}];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class AssessmentsRoutingModule {}
