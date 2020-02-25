<?php

namespace App\Application\Actions\Contents;

use App\Domain\Contents\ContentsObject;
use App\Application\Actions\ActionPayload;
use App\Application\Actions\Contents\ContentsAction;
use Psr\Http\Message\ResponseInterface as Response;

final class ContentsCreateAction extends ContentsAction
{
    /**
     * {@inheritdoc}
     */
    protected function action(): Response
    {
        // Collect input from the HTTP request
        $input = (array)$this->request->getParsedBody();

        // Mapping (should be done in a mapper class)
        $content = new ContentsObject();
        $content->title = $input['title'];
        $content->metadata = $input['metadata'];

        // Invoke the Domain with inputs and retain the result
        $id = $this->service->create($content, $userId);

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