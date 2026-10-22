defmodule BezgelorWorld.FieldKit.ProtocolTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.FieldKit.Protocol

  test "a request is read with its version, id, op and args" do
    assert {:ok, %{v: 1, id: 7, op: "quest.info", args: %{"quest_id" => 3480}}} =
             Protocol.decode(~s({"v":1,"id":7,"op":"quest.info","args":{"quest_id":3480}}))

    assert {:ok, %{args: %{}}} = Protocol.decode(~s({"v":1,"id":1,"op":"hello"}))
    assert {:ok, %{args: %{}}} = Protocol.decode(~s({"v":1,"id":1,"op":"hello","args":null}))
  end

  test "malformed requests are refused with a code, and the id when it could be read" do
    assert {:error, nil, "bad_request", _, _} = Protocol.decode("not json")
    assert {:error, nil, "bad_request", _, _} = Protocol.decode("[1,2]")
    assert {:error, nil, "bad_request", _, _} = Protocol.decode(<<0xFF, 0xFE>>)
    assert {:error, nil, "bad_request", _, _} = Protocol.decode(~s({"v":1,"op":"hello"}))
    assert {:error, nil, "bad_request", _, _} = Protocol.decode(~s({"v":1,"id":-1,"op":"hello"}))
    assert {:error, 4, "bad_request", _, _} = Protocol.decode(~s({"v":1,"id":4}))
    assert {:error, 4, "bad_request", _, _} = Protocol.decode(~s({"v":1,"id":4,"op":""}))

    assert {:error, 4, "bad_request", _, _} =
             Protocol.decode(~s({"v":1,"id":4,"op":"x","args":[1]}))

    assert {:error, 4, "bad_request", _, %{supported: [1]}} =
             Protocol.decode(~s({"id":4,"op":"x"}))
  end

  test "another protocol version is answered with the versions the server speaks" do
    assert {:error, 9, "unsupported_version", _, %{supported: [1]}} =
             Protocol.decode(~s({"v":2,"id":9,"op":"hello"}))
  end

  test "a request over the size limit is refused before it is parsed" do
    big =
      ~s({"v":1,"id":1,"op":"bug.submit","args":{"description":") <>
        String.duplicate("a", 9000) <> ~s("}})

    assert {:error, nil, "too_large", _, _} = Protocol.decode(big)
  end

  test "what the server sends is plain ASCII; characters beyond it are escapes" do
    text = Protocol.ok(1, %{title: "Größe – done 😀"})
    refute text =~ ~r/[^\x00-\x7F]/
    assert %{"data" => %{"title" => "Größe – done 😀"}} = Jason.decode!(text)
  end

  test "replies, errors and pushes are JSON objects of version 1" do
    assert %{"v" => 1, "re" => 3, "ok" => true, "data" => %{"a" => 1}, "lines" => ["x"]} =
             Jason.decode!(Protocol.ok(3, %{a: 1}, ["x"]))

    assert %{
             "v" => 1,
             "re" => nil,
             "ok" => false,
             "error" => %{"code" => "bad_request", "message" => "m", "x" => 2}
           } =
             Jason.decode!(Protocol.error(nil, "bad_request", "m", %{x: 2}))

    assert %{"v" => 1, "push" => "bug.status", "data" => %{"report_id" => 5}} =
             Jason.decode!(Protocol.push("bug.status", %{report_id: 5}))
  end
end
