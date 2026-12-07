library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity double_dabble is
  port (
    binary_in : in  std_logic_vector(7 downto 0);
    ones      : out std_logic_vector(3 downto 0);
    tens      : out std_logic_vector(3 downto 0);
    hundreds  : out std_logic_vector(3 downto 0)
  );
end double_dabble;

architecture beh of double_dabble is
begin

  process(binary_in)
    variable temp : std_logic_vector(11 downto 0);
    variable bcd  : unsigned(15 downto 0) := (others => '0');
  begin
    bcd := (others => '0');
    temp(11 downto 0) := "0000" & binary_in;

    for i in 0 to 11 loop
      if bcd(3 downto 0) > 4 then
        bcd(3 downto 0) := bcd(3 downto 0) + 3;
      end if;

      if bcd(7 downto 4) > 4 then
        bcd(7 downto 4) := bcd(7 downto 4) + 3;
      end if;

      if bcd(11 downto 8) > 4 then
        bcd(11 downto 8) := bcd(11 downto 8) + 3;
      end if;

      bcd  := bcd(14 downto 0) & temp(11);
      temp := temp(10 downto 0) & '0';
    end loop;

    ones     <= std_logic_vector(bcd(3 downto 0));
    tens     <= std_logic_vector(bcd(7 downto 4));
    hundreds <= std_logic_vector(bcd(11 downto 8));
  end process;

end beh;
