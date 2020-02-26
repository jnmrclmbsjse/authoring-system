<?php

namespace App\Domain\Courses;

use ParagonIE\EasyDB\EasyDB;
use App\Domain\Courses\CoursesObject;
use PHPassLib\Application\Context;
use Psr\Container\ContainerInterface;
use App\Application\Interfaces\FactoryInterface;

/**
 * Repository.
 */
class CoursesRepository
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
     * Insert user row.
     *
     * @param CoursesObject $user The user
     *
     * @return int The new ID
     */
    public function insert(CoursesObject $course): int
    {
        $now = new \DateTime();
        $row = [
            'fldCourseCode' => $course->code,
            'fldCourseTitle' => $course->title,
            'fldCourseModified' => $now->format('Y-m-d H:i:s'),
        ];

        $this->connection->insert('tblCourses', $row);

        $id = (int)$this->connection->lastInsertId();

        return $id;
    }

    /**
     * Create a new assignment instance.
     *
     * @param array $request
     *
     * @return int The new ID
     */
    public function insertAssignment($data): int
    {
        $sql = "SELECT tblRoles.fldRoleTitle AS role FROM tblUsers LEFT JOIN tblRoles ON tblUsers.tblRoles_fldRoleId = tblRoles.fldRoleId WHERE tblUsers.fldUserId = ? AND tblUsers.fldUserDeleted != 1;";

        $account = $this->connection->row($sql, $data['user']);
        $sql = null;

        if ($account['role'] === 'Teachers') {
            $sql = "SELECT tblTeachers.fldTeacherId AS id FROM tblTeachers WHERE tblTeachers.tblUsers_fldUserId = ?;";
            if ($sql) {
                $id = $this->connection->cell($sql, $data['user']);
                $now = new \DateTime();
                $row = [
                    'tblTeachers_fldTeacherId' => $id,
                    'tblCourses_fldCourseId' => $data['course'],
                    'fldTeacherCourseModified' => $now->format('Y-m-d H:i:s'),
                ];
    
                $exist = $this->connection->cell('SELECT fldTeacherCourseId AS id FROM tblTeachersCourses WHERE fldTeacherCourseDeleted != 1 AND tblTeachers_fldTeacherId = ?', $id);
                
                if ($exist) {
                    $this->connection->update('tblTeachersCourses', $row, [
                        'tblTeachers_fldTeacherId' => $id
                    ]);
                    return $exist;
                }
    
                $this->connection->insert('tblTeachersCourses', $row);
            }
        }
        
        if ($account['role'] === 'Students') {
            $sql = "SELECT tblStudents.fldStudentId AS id FROM tblStudents WHERE tblStudents.tblUsers_fldUserId = ?;";
            if ($sql) {
                $id = $this->connection->cell($sql, $data['user']);
                $now = new \DateTime();
                $row = [
                    'tblStudents_fldStudentId' => $id,
                    'tblCourses_fldCourseId' => $data['course'],
                    'fldStudentCourseModified' => $now->format('Y-m-d H:i:s'),
                ];
    
                $exist = $this->connection->cell('SELECT fldStudentCourseId AS id FROM tblStudentsCourses WHERE fldStudentCourseDeleted != 1 AND tblStudents_fldStudentId = ?', $id);
                
                if ($exist) {
                    $this->connection->update('tblStudentsCourses', $row, [
                        'tblStudents_fldStudentId' => $id
                    ]);
                    return $exist;
                }
    
                $this->connection->insert('tblStudentsCourses', $row);
            }
        }

        

        return (int)$this->connection->lastInsertId();
    }

    /**
     * Find all courses
     *
     * @return array Courses list
     */
    public function findAll(): array
    {

        $sql = "SELECT tblCourses.fldCourseId AS id, tblCourses.fldCourseCode AS code, tblCourses.fldCourseTitle AS title, tblCourses.fldCourseCreated AS created FROM tblCourses WHERE tblCourses.fldCourseDeleted != 1";

        try {
            $courses = $this->connection->run($sql);
            if ($courses) {
                return $courses;
            } else {
                return null;
            }    
        } catch (Exception $e) {
            return null;
        }
    }
}