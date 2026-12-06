pragma SPARK_Mode (On);
package body Monitor_Policy is

   function Decide (R : Request) return Decision is
   begin
      if Is_Allowed_By_Policy (R) then
         return Allow;
      else
         return Deny;
      end if;
   end Decide;

end Monitor_Policy;
