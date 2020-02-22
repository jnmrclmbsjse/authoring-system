<?php

namespace App\Application\Actions\Concepts;

use App\Domain\Concepts\ConceptsObject;
use App\Application\Actions\ActionPayload;
use App\Application\Actions\Concepts\ConceptsAction;
use Psr\Http\Message\ResponseInterface as Response;

final class ConceptsCreateAction extends ConceptsAction
{
    /**
     * {@inheritdoc}
     */
    protected function action(): Response
    {
        // Collect input from the HTTP request
        $input = (array)$this->request->getParsedBody();

        $userId = $input['userId'];
        // Mapping (should be done in a mapper class)
        $concept = new ConceptsObject();
        $concept->title = $input['title'];
        $concept->metadata = $input['metadata'];

        // Invoke the Domain with inputs and retain the result
        $id = $this->service->create($concept, $userId);

        // Transform the result into the JSON representation
        $response = [
            'id' => $id,
            'message' => 'Concept has been created',
        ];

        // Build the HTTP response
        $payload = new ActionPayload(201, $response);
        return $this->respond($payload);
    }
}