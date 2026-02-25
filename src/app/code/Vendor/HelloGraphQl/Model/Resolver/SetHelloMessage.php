<?php

namespace Vendor\HelloGraphQl\Model\Resolver;

use Magento\Framework\GraphQl\Query\ResolverInterface;
use Magento\Framework\GraphQl\Config\Element\Field;
use Magento\Framework\GraphQl\Schema\Type\ResolveInfo;

class SetHelloMessage implements ResolverInterface
{
    public function resolve(
        Field $field,
        $context,
        ResolveInfo $info,
        array $value = null,
        array $args = null
    ) {
        $name = $args['name'] ?? 'World';

        // Aqui poderia salvar em banco, chamar service, etc.
        // Estamos simulando uma operação de escrita.

        return "Hello {$name}, mutation received";
    }
}