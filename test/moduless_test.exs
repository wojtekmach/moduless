use Moduless

def add(a, b) do
  a + b
end

def mult(a, b) do
  a * b
end

defmodule ModulessTest do
  use ExUnit.Case, async: true

  test "it works" do
    assert add(1, 2) == 3
    assert mult(2, 2) == 4
  end
end
