<?php
declare(strict_types=1);

namespace App\Application\Middleware;

use Firebase\JWT\JWT;
use Psr\Http\Message\ResponseInterface as Response;
use Psr\Http\Server\MiddlewareInterface as Middleware;
use Psr\Http\Message\ServerRequestInterface as Request;
use Psr\Http\Server\RequestHandlerInterface as RequestHandler;

class TokenMiddleware implements Middleware
{
    /**
     * {@inheritdoc}
     */
    public function process(Request $request, RequestHandler $handler): Response
    {
        $token = $request->getHeader('X-Session-Token')[0];
        if ($token && $token !== 'undefined') {
            $payload = JWT::decode($token, getenv('jwt_secret'), ['HS256']);
            $request = $request->withAttribute('tokenPayload', $payload);
        }
        return $handler->handle($request);
    }
}
