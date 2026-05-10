# Agenda CLI

Projeto em Elixir para gerenciamento de contatos.

## Instalar dependências

```bash
mix deps.get
```

## Executar

```bash
mix run
```

## Comandos

### Adicionar

```bash
add --name Ana --company Acme --phone 85999999999 --email ana@gmail.com
```

### Listar

```bash
list
```

### Mostrar

```bash
show ID
```

### Buscar

```bash
search --name ana
```

### Editar

```bash
edit ID --phone 85988888888
```

### Deletar

```bash
del ID
```

### Sair

```bash
exit
```