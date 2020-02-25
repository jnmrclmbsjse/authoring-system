import { Component, AfterViewInit, ViewChild, ElementRef, OnInit } from '@angular/core';
import { GraphsService } from "@helpers/graph.service";
import { MxHierarchicalLayout, MXUTILITIES, MxCodec } from '@helpers/mxgraph.class';
import { switchMap } from 'rxjs/operators';
import { ParamMap, ActivatedRoute } from '@angular/router';
import { of } from 'rxjs';
import { ModalDirective } from 'ngx-bootstrap';
import { FileUploadService } from '@app/helpers/fileupload.service';
import { NodesRepository } from '@app/repository/nodes';
import { FormGroup, FormBuilder, FormArray } from '@angular/forms';
import { QuizzesRepository } from '@app/repository/quizzes';

@Component({
  templateUrl: 'show.component.html'
})
export class ContentsShowComponent implements AfterViewInit {
    @ViewChild('diagram') diagram: ElementRef;
    @ViewChild('toolbar') toolbar: ElementRef;
    @ViewChild('divQuiz') divQuiz: ElementRef;
    @ViewChild('modalUpload') public modalUpload: ModalDirective;
    @ViewChild('modalQuiz') public modalQuiz: ModalDirective;

    private fileToUpload: File = null;
    private graph = null;
    private activeCell = null;
    private nodeId = null;
    private node = null;

    public dynamicQuestionsForm: FormGroup;

    constructor(
        private graphService: GraphsService,
        private nodeRepository: NodesRepository,
        private quizRepository: QuizzesRepository,
        private route: ActivatedRoute,
        private fileUploadService: FileUploadService,
        private _formBuilder: FormBuilder
    ) { }

    ngOnInit() {
        this.dynamicQuestionsForm = this._formBuilder.group({
            questions: new FormArray([])
        });

        this.addQuestions();
    }

    // convenience getters for easy access to form fields
    get f() { return this.dynamicQuestionsForm.controls; }
    get t() { return this.f.questions as FormArray; }

    async ngAfterViewInit() {
        this.route.paramMap.pipe(
          switchMap((params: ParamMap) =>
            of (params.get('contentId'))
          )
        ).subscribe(async (id) => {
            this.nodeId = id;

            this.graph = this.graphService.initGraph(this.diagram, this.toolbar);
            this.graphService.addCustomVertex(this.graph, 'assets/img/icons/rectangle.png', 200, 80, '', 'word');
            this.graphService.addCustomVertex(this.graph, 'assets/img/icons/rectangle.png', 200, 80, '', 'presentation');
            this.graphService.addCustomVertex(this.graph, 'assets/img/icons/rectangle.png', 200, 80, '', 'quiz');
            this.graphService.addCustomVertex(this.graph, 'assets/img/icons/rectangle.png', 200, 80, '', 'video');
            this.graphService.addCustomVertex(this.graph, 'assets/img/icons/rectangle.png', 200, 80, '', 'final');

            this.graph.popupMenuHandler.factoryMethod = (menu, cell, evt) => {
                return this.createPopupMenu(this.graph, menu, cell, evt);
            };

            try {
                this.node = await this.nodeRepository.getNodeDetails(this.nodeId);
                const { title, metadata } = this.node;

                var doc = MXUTILITIES.mxUtils.parseXml(metadata);
                var codec = new MxCodec(doc);
                codec.decode(doc.documentElement, this.graph.getModel());
                // Installs a popupmenu handler using local function (see below).
				
            } finally {
                this.graph.getModel().endUpdate();
            };
        });
        
    }

    addQuestions() {
        this.t.push(this._formBuilder.group({
            topic: [''],
            answer: ['']
        }));
    }

    async onQuestionsFormSubmit() {
        const fileVertex = this.graph.insertVertex(this.activeCell, null, this.activeCell.getId(), 0.03, 0.6, 30, 30, 'quiz', true);
        fileVertex.setConnectable(false);
        this.modalQuiz.hide();
        // alert('SUCCESS!! :-)\n\n' + JSON.stringify(this.dynamicQuestionsForm.value, null, 4));
        // console.log(;
        const { questions } = this.dynamicQuestionsForm.value;
        let payload = [];
        questions.forEach((question) => {
            const topic = question.topic;
            const answer = question.answer;
            const answers = answer.split('\n');
            const builder = {
                topic,
                answers
            };
            payload.push(builder);
        });

        const contentId = this.activeCell.getId();
        const id = await this.quizRepository.createQuiz(payload, contentId);
        console.log(id);
    }

    handleFileInput(files: FileList) {
        this.fileToUpload = files.item(0);
    }

    async uploadFileToActivity() {
      const filename = await this.fileUploadService.postFile(this.fileToUpload);
      const fileVertex = this.graph.insertVertex(this.activeCell, null, filename, 0.85, 0.6, 30, 30, 'image', true);
      fileVertex.setConnectable(false);
      this.modalUpload.hide();
    }

    async onClickSaveConcept() {
        const encoder = new MxCodec(null);
        const node = encoder.encode(this.graph.getModel());
        // console.log(node);

        console.log(this.graph.getChildCells(this.graph.getDefaultParent()));
        let contents = [];
        Object.values(this.graph.getChildVertices(this.graph.getDefaultParent())).forEach((element: any) => {
            const id = element.getId();
            const title = element.getValue().localName ? element.getValue().localName : element.getValue();
            const identifier = element.getChildAt(0);
            const file = element.getChildAt(1);
            console.log(file);
            const filename = file.getValue();
            const type = identifier.getValue();
            const content = {
                id,
                title,
                type,
                filename
            };

            contents.push(content);

        })
        const xmlString = MXUTILITIES.mxUtils.getXml(node); // fetch xml (string or document/node)

        let metadata = xmlString.replace(/Mx/g, 'mx');
        const body = {
            id: this.nodeId,
            title: "Node",
            metadata,
            contents
            // userId: this.userId
        };

        const conceptId = await this.nodeRepository.createNodes(body);
    }

    public addQuestion() {
        this.divQuiz.nativeElement.insertAdjacentHTML('beforeend', '<div class="col-md-12 border-bottom">\
        <textarea class="form-control mt-2" placeholder="Enter question here" rows="5"></textarea>\
        <textarea class="form-control mb-2 mt-2" placeholder="Enter answers here. Each entry should be separated by new line. Add (c) before the answer \content to define the correct answer" rows="4"></textarea>\
      </div>');
    }

    private createPopupMenu(graph, menu, cell, evt) {
        if (cell != null) {
            console.log(cell.getValue());
            if (cell.getValue().getAttribute('type').toString() === 'quiz') {
                menu.addItem('Create quiz', 'editors/images/image.gif', () => {
                  this.activeCell = cell;
                    this.modalQuiz.show();
                });
            }
            menu.addItem('Upload file', 'editors/images/image.gif', () => {
              this.activeCell = cell;
              this.modalUpload.show();
            });
        }
    };
}
