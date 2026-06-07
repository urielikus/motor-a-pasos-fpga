library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity stepper_motor is
    Port(
        CLK : in STD_LOGIC;
        DIRECTION : in STD_LOGIC;
        A : out STD_LOGIC;
        B : out STD_LOGIC;
        n_A : out STD_LOGIC;
        n_B : out STD_LOGIC
    );
end stepper_motor;

architecture Behavioral of stepper_motor is

    -- Estados
    type states is (S0,S1,S2,S3);
    signal Q_state : states := S0;
    signal D_state : states;

    -- Divisor de frecuencia (ajústalo según velocidad deseada)
    signal counter : integer := 0;
    constant LIMIT : integer := 500000;  -- más grande = más lento

begin

-- Divisor de frecuencia
process(CLK)
begin
    if rising_edge(CLK) then
        if counter >= LIMIT then
            counter <= 0;
            Q_state <= D_state;
        else
            counter <= counter + 1;
        end if;
    end if;
end process;

-- Máquina de estados (4 pasos clásicos)
process(Q_state, DIRECTION)
begin
    case Q_state is

        when S0 =>
            if DIRECTION='0' then D_state <= S1;
            else D_state <= S3; end if;

        when S1 =>
            if DIRECTION='0' then D_state <= S2;
            else D_state <= S0; end if;

        when S2 =>
            if DIRECTION='0' then D_state <= S3;
            else D_state <= S1; end if;

        when S3 =>
            if DIRECTION='0' then D_state <= S0;
            else D_state <= S2; end if;

    end case;
end process;

-- Salidas
process(Q_state)
begin
    case Q_state is
        when S0 => A<='1'; B<='0'; n_A<='0'; n_B<='1';
        when S1 => A<='1'; B<='1'; n_A<='0'; n_B<='0';
        when S2 => A<='0'; B<='1'; n_A<='1'; n_B<='0';
        when S3 => A<='0'; B<='0'; n_A<='1'; n_B<='1';
    end case;
end process;

end Behavioral;