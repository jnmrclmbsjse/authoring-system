import { Component, OnInit } from '@angular/core';
import { NgForm, FormBuilder, FormGroup, FormArray, FormControl } from '@angular/forms';

import { HabitsRepository } from '@app/repository/habits';
import { Router } from '@angular/router';
import { LocalStorageHelper } from '@app/helpers/localstorage.service';
import { TokenRepository } from '@app/repository/token';
import { UsersRepository } from '@app/repository/users';
import { TokenService } from '@app/helpers/token.service';

@Component({
  templateUrl: 'take.component.html'
})
export class HabitsTakeComponent implements OnInit {
    public objectKeys = Object.keys;
  
    public questions;
    public token;
    public studentId;
    public userId;
    constructor(
      private habitsRepository: HabitsRepository,
      private tokenRepository: TokenRepository,
      private tokenService: TokenService,
      private router: Router,
      private storage: LocalStorageHelper
    ) {}

    async ngOnInit() {
        const token = this.storage.retrieve('a-ext-token');
        const { questions } = await this.habitsRepository.getQuestionnaire();
        let questionsByCategory = [];
        questions.forEach(question => {
           const category = question.category.replace(/_/g, ' ');
           if (questionsByCategory[category] === undefined) {
            questionsByCategory[category] = [];
            questionsByCategory[category].push({
                id: question.id,
                content: question.content
            });
           } else {
               questionsByCategory[category].push({
                id: question.id,
                content: question.content
            });
           }
        });
        this.questions = questionsByCategory;

        const { extra: { studentId, id: userId } } = await this.tokenRepository.decode(token);
        this.studentId = studentId;
        this.userId = userId;
    }

    async onHabitsFormSubmit({ value: fields }: NgForm) {
        console.log(fields);
        await this.habitsRepository.submitHabit(fields, this.studentId);
        await this.tokenService.refresh();
        // console.log(score);
        // this.router.navigate(['/dashboard']);
        window.location.href = "/dashboard";
    }

    async createHabits({ value: fields }: NgForm) {
        const id = await this.habitsRepository.createHabits(fields);

        if (id) {
            this.router.navigate(['/dashboard']);
        }
    }
}
