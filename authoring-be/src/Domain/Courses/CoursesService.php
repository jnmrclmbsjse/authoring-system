<?php

namespace App\Domain\Courses;

use ParagonIE\EasyDB\EasyDB;
use ParagonIE\EasyDB\Factory;
use UnexpectedValueException;
use App\Domain\Courses\CoursesObject;
use App\Domain\Courses\CoursesRepository;

/**
 * Service.
 */
final class CoursesService
{
    /**
     * @var CoursesRepository
     */
    private $repository;

    /**
     * The constructor.
     *
     */
    public function __construct(CoursesRepository $repository)
    {
        $this->repository = $repository;
    }

    /**
     * Create a new user.
     *
     * @param CoursesObject $user The user data
     *
     * @return int The new user ID
     */
    public function create(CoursesObject $course): int
    {
        // Insert user
        $courseId = $this->repository->insert($course);

        // Logging here: User created successfully

        return $courseId;
    }

    /**
     * Get all courses.
     *
     * @return array Courses list
     */
    public function list(): array
    {
        $courses = $this->repository->findAll();
        return $courses;
    }

    /**
     * Get all courses with teachers.
     *
     * @return array Courses list
     */
    public function coursesTeachersList(): array
    {
        $courses = $this->repository->findAllCoursesTeachers();
        return $courses;
    }

    /**
     * Assign a course to user.
     *
     * @param array $request The course and user id
     *
     * @return int the assignment id
     */
    public function assign($courseId, $userId, $role): int
    {
        // Insert user
        if ($role == 'student') {
            $assignmentId = $this->repository->insertStudentAssignment($courseId, $userId);
        }

        if ($role == 'teacher') {
            $assignmentId = $this->repository->insertTeacherAssignment($courseId, $userId);
        }

        // Logging here: User created successfully

        return $assignmentId;
    }
}