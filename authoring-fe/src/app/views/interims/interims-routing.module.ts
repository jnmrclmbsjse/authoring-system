import { NgModule } from '@angular/core';
import { Routes, RouterModule } from '@angular/router';

import { InterimsShowComponent } from '@views/interims/show/show.component';
// import { InterimBaseComponent } from '@views/concepts/base.component';

const routes: Routes = [{
  path: '',
  data: {
    title: 'Interims'
  },
  children: [{
      path: '',
      component: InterimsShowComponent,
      data: {
        title: 'Student interim'
      },
    },
    {
      path: 'contents',
      loadChildren: () => import('@views/interims/contents/contents.module').then(m => m.ContentsModule)
    }
    
    // {
    //   path: ':id',
    //   component: InterimBaseComponent,
    //   data: {
    //     title: 'Concept map'
    //   },
    //   children: [{
    //       path: '',
    //       component: InterimShowComponent,
    //     },
    //     {
    //       path: 'contents',
    //       loadChildren: () => import('@views/concepts/contents/contents.module').then(m => m.ContentsModule)
    //     }
    //   ]
    // }
  ]
}];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class InterimsRoutingModule {}
