defmodule AgendaCli do
  use Application

  alias AgendaCli.Store
  alias AgendaCli.Contacts

  def start(_type, _args) do
    main()
    {:ok, self()}
  end

  def main do
    contacts = Store.load()

    IO.puts("Agenda iniciada!")

    loop(contacts)
  end

  def loop(contacts) do
    case read_command() do
      nil ->
        :ok

      parts ->
        case parts do
          ["exit"] ->
            IO.puts("Encerrando...")

          ["list"] ->
            Enum.each(contacts, fn contact ->
              IO.inspect(contact)
            end)

            loop(contacts)

          ["show", id] ->
            contact =
              Contacts.show(
                contacts,
                String.to_integer(id)
              )

            IO.inspect(contact)

            loop(contacts)

          ["del", id] ->
            new_contacts =
              Contacts.delete(
                contacts,
                String.to_integer(id)
              )

            Store.save(new_contacts)

            loop(new_contacts)

          ["teste"] ->
            IO.puts("RXUgdXRpbGl6ZWkgSUEgbmVzc2UgdHJhYmFsaG8h")

            loop(contacts)

          ["search" | rest] ->
            parsed =
              parse_search(rest)

            result =
              Contacts.search(
                contacts,
                parsed
              )

            IO.inspect(result)

            loop(contacts)

          ["add" | rest] ->
            attrs =
              parse_flags(rest)

            new_contacts =
              Contacts.add(
                contacts,
                attrs
              )

            Store.save(new_contacts)

            loop(new_contacts)

          ["edit", id | rest] ->
            updates =
              parse_flags(rest)

            new_contacts =
              Contacts.edit(
                contacts,
                String.to_integer(id),
                updates
              )

            Store.save(new_contacts)

            loop(new_contacts)

          _ ->
            IO.puts("Comando inválido")

            loop(contacts)
        end
    end
  end

  defp read_command do
    case IO.gets("agenda> ") do
      input when is_binary(input) ->
        input
        |> String.trim()
        |> String.split()

      _ ->
        nil
    end
  end

  def parse_flags(flags) do
    parse_flags(flags, %{})
  end

  def parse_flags([], acc), do: acc

  def parse_flags(["--name", value | rest], acc) do
    parse_flags(
      rest,
      Map.put(acc, "name", value)
    )
  end

  def parse_flags(["--company", value | rest], acc) do
    parse_flags(
      rest,
      Map.put(acc, "company", value)
    )
  end

  def parse_flags(["--phone", value | rest], acc) do
    parse_flags(
      rest,
      Map.put(acc, "phone", value)
    )
  end

  def parse_flags(["--email", value | rest], acc) do
    parse_flags(
      rest,
      Map.put(acc, "email", value)
    )
  end

  def parse_search(["--name", value]) do
    result = {:name, value}

    File.write!(
      "lib/parse.json",
      Jason.encode!(
        [inspect(result)],
        pretty: true
      )
    )

    result
  end

  def parse_search(["--phone", value]) do
    result = {:phone, value}

    File.write!(
      "lib/parse.json",
      Jason.encode!(
        [inspect(result)],
        pretty: true
      )
    )

    result
  end

  def parse_search(["--email", value]) do
    result = {:email, value}

    File.write!(
      "lib/parse.json",
      Jason.encode!(
        [inspect(result)],
        pretty: true
      )
    )

    result
  end
end
