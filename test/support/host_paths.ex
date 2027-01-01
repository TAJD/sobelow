defmodule Sobelow.HostPaths do
  @moduledoc false

  @doc "Give quoted absolute paths a drive on Windows, where `/etc` alone is not absolute."
  @spec absolute(String.t()) :: String.t()
  def absolute(source) do
    case :os.type() do
      {:win32, _} ->
        source
        |> String.replace(~r/(["'])\//, "\\1c:/")
        |> String.replace("[47, ", "[99, 58, 47, ")

      _ ->
        source
    end
  end
end
