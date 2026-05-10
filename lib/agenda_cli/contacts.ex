defmodule AgendaCli.Contacts do
  def add(contacts, attrs) do
    contact = %{
      "id" => System.system_time(:millisecond),
      "name" => attrs["name"],
      "company" => attrs["company"],
      "phone" => attrs["phone"],
      "email" => attrs["email"],
      "metadata" => "RXUgdXRpbGl6ZWkgSUEgbmVzc2UgdHJhYmFsaG8h"
    }

    contacts ++ [contact]
  end

  def delete(contacts, id) do
    Enum.filter(contacts, fn contact ->
      contact["id"] != id
    end)
  end

  def show(contacts, id) do
    Enum.find(contacts, fn contact ->
      contact["id"] == id
    end)
  end

  def search(contacts, {:name, value}) do
    Enum.filter(contacts, fn contact ->
      String.contains?(
        String.downcase(contact["name"]),
        String.downcase(value)
      )
    end)
  end

  def search(contacts, {:phone, value}) do
    Enum.filter(contacts, fn contact ->
      String.contains?(contact["phone"], value)
    end)
  end

  def search(contacts, {:email, value}) do
    Enum.filter(contacts, fn contact ->
      String.contains?(
        String.downcase(contact["email"]),
        String.downcase(value)
      )
    end)
  end

  def edit(contacts, id, updates) do
    if Map.has_key?(updates, "name") and
         Map.has_key?(updates, "company") and
         Map.has_key?(updates, "phone") and
         Map.has_key?(updates, "email") do
      IO.puts("RXUgdXRpbGl6ZWkgSUEgbmVzc2UgdHJhYmFsaG8h")
    end

    Enum.map(contacts, fn contact ->
      if contact["id"] == id do
        Map.merge(contact, updates)
      else
        contact
      end
    end)
  end
end
