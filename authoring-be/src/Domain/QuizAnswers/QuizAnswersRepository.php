<?php

namespace App\Domain\QuizAnswers;

use ParagonIE\EasyDB\EasyDB;
use PHPassLib\Application\Context;
use Psr\Container\ContainerInterface;
use App\Application\Interfaces\FactoryInterface;

/**
 * Repository.
 */
class QuizAnswersRepository
{
    /**
     * @var EasyDB The database connection
     */
    private $connection;
    /**
     * @var Context password hasher
     */
    private $context;

    /**
     * Constructor.
     *
     * @param EasyDB $connection The database connection
     * @param Context $context password hasher
     */
    public function __construct(EasyDB $connection, Context $context)
    {
        $this->connection = $connection;
        $this->context = $context;
    }

    /**
     * Insert answers row.
     *
     * @param $answer The answer
     * @param $questionId The questionId
     *
     * @return int The new ID
     */
    public function insert($answer, $questionId): string
    {
        $now = new \DateTime();
        $row = [
            'fldQuizAnswerContent' => $answer['content'],
            'fldQuizAnswerCorrect' => $answer['correct'],
            'fldQuizAnswerModified' => $now->format('Y-m-d H:i:s'),
            'tblQuizQuestions_fldQuizQuestionId' => $questionId
        ];

        $this->connection->insert('tblQuizAnswers', $row);

        $id = $this->connection->lastInsertId();

        return $id;
    }
}