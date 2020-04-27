<?php

namespace App\Domain\Logs;

use UnexpectedValueException;
use App\Domain\Logs\LogsRepository;

/**
 * Service.
 */
final class LogsService
{

    /**
     * @var LogsRepository
     */
    private $repository;

    /**
     * The constructor.
     *
     */
    public function __construct(LogsRepository $repository)
    {
        $this->repository = $repository;
    }

    /**
     * Get all logs.
     *
     * @return array Users list
     */
    public function list(): array
    {
        $logs = $this->repository->findAll();

        if (!$logs) {
            throw new UsersNotFoundException;
        }

        return $logs;
    }
}