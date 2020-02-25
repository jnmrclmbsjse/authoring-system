<?php

namespace App\Domain\Quizzes;

use ParagonIE\EasyDB\EasyDB;
use ParagonIE\EasyDB\Factory;
use UnexpectedValueException;
use App\Domain\QuizAnswers\QuizAnswersRepository;
use App\Domain\QuizQuestions\QuizQuestionsRepository;

/**
 * Service.
 */
final class QuizzesService
{
    private $answerRepository;
    private $questionRepository;

    /**
     * The constructor.
     *
     */
    public function __construct(QuizAnswersRepository $answerRepository, QuizQuestionsRepository $questionRepository)
    {
        $this->answerRepository = $answerRepository;
        $this->questionRepository = $questionRepository;
    }

    /**
     * Create a new quiz.
     *
     * @return int The content id
     */
    public function create($items, $contentId): string
    {
        // Insert question and answers
        foreach ($items as $item) {
            $question = $item['topic'];
            $questionId = $this->questionRepository->insert($question, $contentId);

            $answers = $item['answers'];
            foreach ($answers as $answer) {
                $answerObject = [];
                $answerObject['content'] = $answer;
                $answerObject['correct'] = 0;
                if (strpos($answer, '(c)') !== false) {
                    $answerObject['content'] = str_replace('(c)', '', $answer);
                    $answerObject['correct'] = 1;
                }
                $answerId = $this->answerRepository->insert($answerObject, $questionId);
            }
        }
        // Logging here: User created successfully

        return $contentId;
    }
}