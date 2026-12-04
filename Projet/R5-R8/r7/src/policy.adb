pragma SPARK_Mode (On);
package body Policy is
   function Decide (R : Request) return Decision is
   begin
      if Allows_Return(R) then return Allow;   -- P4
      elsif R.State = Invalid  then return Deny;    -- P6 
      elsif Allows_Published_Service(R)      then return Allow;   -- P2
      elsif Allows_Internal_Egress(R)    then return Allow;   -- P3
      else  return Deny;    -- P1
      end if;
   end Decide;
end Policy;
