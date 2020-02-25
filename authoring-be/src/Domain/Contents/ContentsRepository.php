<?php

namespace App\Domain\Contents;

use ParagonIE\EasyDB\EasyDB;
use App\Domain\Contents\ContentsObject;
use PHPassLib\Application\Context;
use Psr\Container\ContainerInterface;
use App\Application\Interfaces\FactoryInterface;

/**
 * Repository.
 */
class ContentsRepository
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
     * @param ContentsObject $user The user
     *
     * @return int The new ID
     */
    public function insert($content): string
    {
        $now = new \DateTime();
        $row = [
            'fldContentId' => $content['id'],
            'fldContentTitle' => $content['title'],
            'fldContentType' => $content['type'],
            'fldContentFile' => $content['filename'] ? $content['filename'] : null,
            'fldContentModified' => $now->format('Y-m-d H:i:s'),
            'tblNodes_fldNodeId' => $content['nodeId']
        ];

        $this->connection->insert('tblContents', $row);

        $id = (string)$content['id'];

        return $id;
    }

    /**
     * Find content using node ID
     *
     * @param int $id
     *
     * @return array Contents
     */
    public function findContentsByNodeId($nodeId): array
    {

        $sql = "SELECT tblContents.fldContentTitle AS title, tblContents.fldContentType AS type, tblContents.fldContentFile AS filename FROM tblContents WHERE tblContents.tblNodes_fldNodeId = ?;";

        try {
            $contents = $this->connection->run($sql, $nodeId);

            if ($contents) {
                return $contents;
            } else {
                return null;
            }    
        } catch (Exception $e) {
            return null;
        }
    }
}