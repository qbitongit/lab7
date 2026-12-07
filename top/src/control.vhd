library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity control is
  generic (
    pc_width : integer := 5
  );
  port (
    clk       : in  std_logic;
    reset     : in  std_logic;
    exec_blip : in  std_logic;
    state     : out std_logic_vector(1 downto 0);
    pc        : out std_logic_vector(pc_width - 1 downto 0)
  );
end control;

architecture beh of control is
  constant ST_IDLE  : std_logic_vector(1 downto 0) := "00";
  constant ST_FETCH : std_logic_vector(1 downto 0) := "01";
  constant ST_EXEC  : std_logic_vector(1 downto 0) := "10";
  constant ST_WRITE : std_logic_vector(1 downto 0) := "11";

  signal state_reg : std_logic_vector(1 downto 0) := ST_IDLE;
  signal pc_reg    : unsigned(pc_width - 1 downto 0) := (others => '0');
begin

  process(clk, reset)
  begin
    if reset = '0' then
      state_reg <= ST_IDLE;
      pc_reg    <= (others => '0');
    elsif rising_edge(clk) then
      case state_reg is
        when ST_IDLE =>
          if exec_blip = '1' then
            state_reg <= ST_FETCH;
          end if;

        when ST_FETCH =>
          state_reg <= ST_EXEC;

        when ST_EXEC =>
          state_reg <= ST_WRITE;

        when ST_WRITE =>
          pc_reg    <= pc_reg + 1;
          state_reg <= ST_IDLE;

        when others =>
          state_reg <= ST_IDLE;
      end case;
    end if;
  end process;

  state <= state_reg;
  pc    <= std_logic_vector(pc_reg);

end beh;
