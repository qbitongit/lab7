library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.components.all;

entity top is
  port (
    clock      : in  std_logic;
    rst        : in  std_logic;
    execute    : in  std_logic;
    state_leds : out std_logic_vector(1 downto 0);
    hex0       : out std_logic_vector(6 downto 0);
    hex1       : out std_logic_vector(6 downto 0);
    hex2       : out std_logic_vector(6 downto 0)
  );
end top;

architecture arch of top is

  signal rst_sync     : std_logic := '0';
  signal exec_blip    : std_logic := '0';
  signal curr_state   : std_logic_vector(1 downto 0) := "00";
  signal pc_addr      : std_logic_vector(4 downto 0) := (others => '0');
  signal instruction  : std_logic_vector(9 downto 0) := (others => '0');
  signal last_result  : std_logic_vector(7 downto 0) := (others => '0');
  signal r_sig        : std_logic_vector(7 downto 0) := (others => '0');
  signal ones_dabbled : std_logic_vector(3 downto 0);
  signal tens_dabbled : std_logic_vector(3 downto 0);
  signal hund_dabbled : std_logic_vector(3 downto 0);

  -- Aliases splitting the 10-bit instruction into opcode and 8-bit operand
  alias op_code  : std_logic_vector(1 downto 0) is instruction(9 downto 8);
  alias imm_data : std_logic_vector(7 downto 0) is instruction(7 downto 0);

begin

  reset_sync : synchronizer_1bit
    port map (
      clk      => clock,
      reset    => rst,
      async_in => '1',
      sync_out => rst_sync
    );

  exec_blipper : blipper
    port map (
      clk    => clock,
      reset  => rst_sync,
      button => execute,
      blip   => exec_blip
    );

  ctrl : control
    generic map (
      pc_width => 5
    )
    port map (
      clk       => clock,
      reset     => rst_sync,
      exec_blip => exec_blip,
      state     => curr_state,
      pc        => pc_addr
    );

  blink_rom_inst : blink_rom
    port map (
      address => pc_addr,
      clock   => clock,
      q       => instruction
    );

  alu1 : alu
    port map (
      clk    => clock,
      reset  => rst_sync,
      a      => imm_data,
      b      => last_result,
      op     => op_code,
      result => r_sig
    );

  mem : memory
    generic map (
      addr_width => 2,
      data_width => 8
    )
    port map (
      clk   => clock,
      reset => rst_sync,
      state => curr_state,
      din   => r_sig,
      dout  => last_result
    );

  dabbler : double_dabble
    port map (
      binary_in => last_result,
      ones      => ones_dabbled,
      tens      => tens_dabbled,
      hundreds  => hund_dabbled
    );

  ones_seg : seven_seg
    port map (
      bcd           => ones_dabbled,
      seven_seg_out => hex0
    );

  tens_seg : seven_seg
    port map (
      bcd           => tens_dabbled,
      seven_seg_out => hex1
    );

  hundreds_seg : seven_seg
    port map (
      bcd           => hund_dabbled,
      seven_seg_out => hex2
    );

  state_leds <= curr_state;

end arch;
