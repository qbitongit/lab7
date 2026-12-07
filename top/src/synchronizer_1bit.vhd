library ieee;
use ieee.std_logic_1164.all;

entity synchronizer_1bit is
  port (
    clk      : in  std_logic;
    reset    : in  std_logic;
    async_in : in  std_logic;
    sync_out : out std_logic
  );
end synchronizer_1bit;

architecture beh of synchronizer_1bit is
  signal flop1 : std_logic := '0';
  signal flop2 : std_logic := '0';
begin

  double_flop : process(reset, clk)
  begin
    if reset = '0' then
      flop1 <= '0';
      flop2 <= '0';
    elsif rising_edge(clk) then
      flop1 <= async_in;
      flop2 <= flop1;
    end if;
  end process;

  sync_out <= flop2;

end beh;
