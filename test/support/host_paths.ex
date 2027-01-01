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

  # Erlang resolves a relative target from the working directory on Windows.
  @doc "Create a symlink whose relative target starts at the link's own directory."
  @spec ln_s!(Path.t(), Path.t()) :: :ok
  def ln_s!(target, link) do
    case :os.type() do
      {:win32, _} -> File.ln_s!(Path.expand(target, Path.dirname(link)), link)
      _ -> File.ln_s!(target, link)
    end
  end
end
