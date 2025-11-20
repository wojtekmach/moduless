defmodule Moduless do
  defmacro __using__(_) do
    quote do
      import Kernel, except: [def: 2]
      import Moduless, only: [def: 2]
    end
  end

  defmacro def(call, expr) do
    if __CALLER__.module do
      quote do
        Kernel.def(unquote(call), unquote(expr))
      end
    else
      defs =
        if Code.ensure_loaded?(:__MAIN__) do
          apply(:__MAIN__, :__defs__, [])
        else
          []
        end ++ [{call, expr}]

      :code.purge(:__MAIN__)
      :code.delete(:__MAIN__)

      Module.create(
        :__MAIN__,
        for {call, expr} <- defs do
          quote do
            Kernel.def(unquote(call), unquote(expr))
          end
        end ++
          [
            quote do
              def __defs__ do
                unquote(Macro.escape(defs))
              end
            end
          ],
        __CALLER__
      )

      quote do
        import :__MAIN__
        :ok
      end
    end
  end
end
