# `unix` tests need Unix permissions, pipes, errors or filenames.
# `windows_todo` tests show Windows faults that are not fixed or explained yet.
case :os.type() do
  {:win32, _} -> ExUnit.start(exclude: [:unix, :windows_todo])
  _ -> ExUnit.start()
end
