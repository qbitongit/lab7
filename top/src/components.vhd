library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package components is

  component double_dabble is
    port (
      binary_in : in  std_logic_vector(7 downto 0);
      ones      : out std_logic_vector(3 downto 0);
      tens      : out std_logic_vector(3 downto 0);
      hundreds  : out std_logic_vector(3 downto 0)
    );
  end component;

  component alu is
    port (
      clk    : in  std_logic;
      reset  : in  std_logic;
      a      : in  std_logic_vector(7 downto 0);
      b      : in  std_logic_vector(7 downto 0);
      op     : in  std_logic_vector(1 downto 0); -- 00: add, 01: sub, 10: mult, 11: div
      result : out std_logic_vector(7 downto 0)
    );
  end component;

  component memory is
    generic (
      addr_width : integer := 2;
      data_width : integer := 8
    );
    port (
      clk   : in  std_logic;
      reset : in  std_logic;
      state : in  std_logic_vector(1 downto 0);
      din   : in  std_logic_vector(data_width - 1 downto 0);
      dout  : out std_logic_vector(data_width - 1 downto 0)
    );
  end component;

  component blipper is
    port (
      clk    : in  std_logic;
      reset  : in  std_logic;
      button : in  std_logic;
      blip   : out std_logic
    );
  end component;

  component synchronizer_1bit is
    port (
      clk      : in  std_logic;
      reset    : in  std_logic;
      async_in : in  std_logic;
      sync_out : out std_logic
    );
  end component;

  component seven_seg is
    port (
      bcd           : in  std_logic_vector(3 downto 0);
      seven_seg_out : out std_logic_vector(6 downto 0)
    );
  end component;

  component control is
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
  end component;

  component blink_rom is
    port (
      address : in  std_logic_vector(4 downto 0);
      clock   : in  std_logic := '1';
      q       : out std_logic_vector(9 downto 0)
    );
  end component;

end components;
