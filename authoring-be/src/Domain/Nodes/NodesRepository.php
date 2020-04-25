<?php

namespace App\Domain\Nodes;

use ParagonIE\EasyDB\EasyDB;
use App\Domain\Nodes\NodesObject;
use PHPassLib\Application\Context;
use Psr\Container\ContainerInterface;
use App\Application\Interfaces\FactoryInterface;

/**
 * Repository.
 */
class NodesRepository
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
     * Insert node row.
     *
     * @param NodesObject $node The node
     *
     * @return int The new ID
     */
    public function insert(NodesObject $node): string
    {
        $now = new \DateTime();
        $row = [
            'fldNodeId' => $node->id,
            'fldNodeTitle' => $node->title,
            'fldNodeMetadata' => $node->metadata,
            'fldNodeModified' => $now->format('Y-m-d H:i:s'),
        ];

        $exist = $this->connection->cell('SELECT fldNodeId AS id FROM tblNodes WHERE fldNodeDeleted != 1 AND fldNodeId = ?', $node->id);

        if ($exist) {
            $this->connection->update('tblNodes', $row, [
                'fldNodeId' => $node->id
            ]);
            return (string)$exist;
        }

        $this->connection->insert('tblNodes', $row);

        $id = (string)$node->id;

        return $id;
    }

    /**
     * Find node using ID
     *
     * @param int $id
     *
     * @return array Node details
     */
    public function findNodeDetailsById($id): array
    {

        $sql = "SELECT tblNodes.fldNodeTitle AS title, tblNodes.fldNodeMetadata AS metadata FROM tblNodes WHERE tblNodes.fldNodeId = ?;";

        try {
            $details = $this->connection->row($sql, $id);

            if ($details) {
                return $details;
            } else {
                return null;
            }    
        } catch (Exception $e) {
            return null;
        }
    }

}