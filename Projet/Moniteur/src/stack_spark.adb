pragma SPARK_Mode (On);
package body Stack_SPARK is

   procedure Bof
     (Input    : in     String;
      Buffer   :    out Safe_Buffer;
      Accepted :    out Boolean)
   is
      Len : constant Natural := Input'Length;
   begin
      Buffer   := (Length => 0, Data => (others => ' '));
      Accepted := False;

      if Len <= Buffer_Size and then All_Printable (Input) then
         Buffer.Length := Len;

         for K in 1 .. Len loop
            Buffer.Data (K) := Input (Input'First + (K - 1));

            pragma Loop_Invariant (Buffer.Length = Len);
            pragma Loop_Invariant
              (for all J in 1 .. K =>
                 Buffer.Data (J) = Input (Input'First + (J - 1)));
         end loop;

         Accepted := True;
      end if;
   end Bof;

end Stack_SPARK;
