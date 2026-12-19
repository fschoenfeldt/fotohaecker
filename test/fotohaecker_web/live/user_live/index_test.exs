defmodule FotohaeckerWeb.UserLive.IndexTest do
  use FotohaeckerWeb.ConnCase, async: true

  import Mox
  alias Fotohaecker.UserManagement.UserManagementMock

  test "shows error message if fetching the user fails", %{conn: conn} do
    # OnMount.CurrentUser succeeds, the LiveView's own lookup fails
    expect(UserManagementMock, :get, fn "1337" ->
      {:ok, %{id: "1337", nickname: "any_nickname", picture: "https://picsum.photos/300/300"}}
    end)

    expect(UserManagementMock, :get, fn "1337" ->
      {:error, %{"message" => "Service Unavailable", "statusCode" => 503}}
    end)

    conn =
      conn
      |> init_test_session(%{"current_user" => %{id: "1337"}})
      |> get("/fh/en_US/user")

    assert html_response(conn, 200) =~ "503: Service Unavailable"
  end
end
