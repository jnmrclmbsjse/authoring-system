import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';

import { ConceptsCanvasComponent } from '@views/concepts/canvas/canvas.component';
import { ConceptsIndexComponent } from './index/index.component';
import { ConceptsShowComponent } from './show/show.component';

const routes: Routes = [
  {
    path: '',
    data: {
      title: 'Concept maps'
    },
    children: [
      {
        path: '',
        component: ConceptsIndexComponent,
        data: {
          title: 'Concept maps list'
        }
      },
      {
        path: 'c',
        component: ConceptsCanvasComponent,
        data: {
          title: 'Create concept map'
        }
      },
      {
        path: ':id',
        component: ConceptsShowComponent,
        data: {
          title: 'Concept map'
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
