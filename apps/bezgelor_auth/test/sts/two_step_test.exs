defmodule BezgelorAuth.Sts.TwoStepTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorAuth.Sts.{Packet, TwoStep}

  test "parses the client's VerifySecondaryAuth body" do
    assert TwoStep.parse_verify("<Request><AuthType>5</AuthType><Value>123456</Value></Request>") == {5, "123456"}
    assert TwoStep.parse_verify("<Request><AuthType>8</AuthType><Value> ab </Value></Request>") == {8, "ab"}
    assert TwoStep.parse_verify("<Request></Request>") == {nil, ""}
  end

  test "error responses carry the explicit STS code the client maps to its texts" do
    response = Packet.error_response("7", 403, "Forbidden", TwoStep.error_codes().suspended)
    assert response =~ "STS/1.0 403"
    assert response =~ ~s(<Error code="3023")
    assert response =~ "s:7R"
  end
end
