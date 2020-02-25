import { Component, AfterViewInit, ViewChild, ElementRef } from '@angular/core';

@Component({
  templateUrl: 'base.component.html'
})
export class ConceptsBaseComponent {
    private token = null;
    private graph = null;
    private conceptId;
    private concept;

    constructor() { }
}
