library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
  port (
    clk    : in  std_logic;
    reset  : in  std_logic;
    a      : in  std_logic_vector(7 downto 0); -- instruction immediate (7 downto 0)
    b      : in  std_logic_vector(7 downto 0); -- memory latest result
    op     : in  std_logic_vector(1 downto 0); -- 00: add, 01: sub, 10: mult, 11: div
    result : out std_logic_vector(7 downto 0)
  );
end alu;

architecture beh of alu is
  constant OP_ADD  : std_logic_vector(1 downto 0) := "00";
  constant OP_SUB  : std_logic_vector(1 downto 0) := "01";
  constant OP_MULT : std_logic_vector(1 downto 0) := "10";
  constant OP_DIV  : std_logic_vector(1 downto 0) := "11";

  signal mult_temp : std_logic_vector(15 downto 0);
begin

  mult_temp <= std_logic_vector(unsigned(b) * unsigned(a));

  process(clk, reset)
  begin
    if reset = '0' then
      result <= (others => '0');
    elsif rising_edge(clk) then
      case op is
        when OP_ADD =>
          result <= std_logic_vector(unsigned(b) + unsigned(a));

        when OP_SUB =>
          result <= std_logic_vector(unsigned(b) - unsigned(a));

        when OP_MULT =>
          result <= mult_temp(7 downto 0);

        when OP_DIV =>
          if unsigned(a) /= 0 then
            result <= std_logic_vector(unsigned(b) / unsigned(a));
          else
            result <= (others => '0');
          end if;

        when others =>
          result <= (others => '0');
      end case;
    end if;
  end process;

end beh;
