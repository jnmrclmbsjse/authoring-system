import { Component, OnInit } from '@angular/core';
import { NgForm, FormBuilder, FormGroup, FormArray, FormControl } from '@angular/forms';

import { AssessmentsRepository } from '@app/repository/assessments';
import { Router } from '@angular/router';
import { LocalStorageHelper } from '@app/helpers/localstorage.service';

@Component({
  templateUrl: 'take.component.html'
})
export class AssessmentsTakeComponent implements OnInit {
    public items;
    constructor(
      private assessmentsRepository: AssessmentsRepository,
      private router: Router,
      private _formBuilder: FormBuilder,
      private storage: LocalStorageHelper
    ) {}

    public dynamicAssessmentsForm: FormGroup;

    async ngOnInit() {
        this.dynamicAssessmentsForm = this._formBuilder.group({
            assessments: new FormArray([])
        });

        const course = this.storage.retrieve('course');
        const { items } = await this.assessmentsRepository.getQuestionnaire(course);
        this.items = items;
        items.forEach(item => {
            this.addAssessments(item.topic.content, item.answers);
        });
        console.log(this.t.controls[0]['controls']['answers']);
    }

    // convenience getters for easy access to form fields
    get f() { return this.dynamicAssessmentsForm.controls; }
    get t() { return this.f.assessments as FormArray; }
    get a() { return this.f.assessments as FormArray; }

    addAssessments(question, answers) {
        let group: any = {};
        answers.forEach(answer => {
            group[`answer-${answer.id}`] = new FormControl(answer.content);
        });
        // const answerContents = answers.map((answer) => {
        //     return answer.content
        // }).get();
        // let answerContents = [];
        // answers.forEach(answer => {
        //     answerContents.push(answer.content);
        // });
        // console.log(answerContents);
        // this.t.push(this._formBuilder.group({
        //     topic: [{
        //         question
        //     }],
        //     answer: [answerContents]
        // }));
        this.t.push(this._formBuilder.group({
            topic: question,
            answers: new FormGroup(group)
        }));
    }

    async onAssessmentsFormSubmit() {
        const { assessments } = this.dynamicAssessmentsForm.value;
        let items = [];
        assessments.forEach((assessment) => {
            const topic = assessment.topic;
            const answer = assessment.answer;
            const answers = answer.split('\n');
            const builder = {
                topic,
                answers
            };
            items.push(builder);
        });

        const payload = {
            items
        };
        const id = await this.assessmentsRepository.createAssessment(payload);
        this.router.navigate(['/dashboard']);
    }

    async createAssessment({ value: fields }: NgForm) {
        const id = await this.assessmentsRepository.createAssessment(fields);

        if (id) {
            this.router.navigate(['/dashboard']);
        }
    }
}
