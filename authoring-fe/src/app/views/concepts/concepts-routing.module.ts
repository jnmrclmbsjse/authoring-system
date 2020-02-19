import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';

import { ConceptsCanvasComponent } from '@views/concepts/canvas/canvas.component';

const routes: Routes = [
  {
    path: '',
    data: {
      title: 'Concepts'
    },
    children: [
      {
        path: 'c',
        component: ConceptsCanvasComponent,
        data: {
          title: 'Users list'
        }
      }
    ]
  }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class ConceptsRoutingModule {}
