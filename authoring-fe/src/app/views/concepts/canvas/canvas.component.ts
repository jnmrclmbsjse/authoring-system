import { Component, AfterViewInit, ViewChild, ElementRef } from '@angular/core';
// import { mxgraph } from 'mxgraph';

// declare var require: any;

// const mx: typeof mxgraph = require('mxgraph')({
// 	mxBasePath: 'mxgraph'
// });

@Component({
  templateUrl: 'canvas.component.html'
})
export class ConceptsCanvasComponent implements AfterViewInit {
    @ViewChild('graphContainer') graphContainer: ElementRef;

    ngAfterViewInit() {
      const graph = new mxGraph(this.graphContainer.nativeElement);

      try {
        const parent = graph.getDefaultParent();
        graph.getModel().beginUpdate();

        const vertex1 = graph.insertVertex(parent, '1', 'Vertex 1', 0, 0, 200, 80);
        const vertex2 = graph.insertVertex(parent, '2', 'Vertex 2', 0, 0, 200, 80);

        // graph.insertEdge(parent, '', '', vertex1, vertex2);
        // console.log(graph.getView());

      } finally {
        graph.getModel().endUpdate();
        new mxHierarchicalLayout(graph).execute(graph.getDefaultParent());
      }
    }
}
