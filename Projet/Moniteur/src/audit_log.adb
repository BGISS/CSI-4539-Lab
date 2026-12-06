pragma SPARK_Mode (On);
package body Audit_Log is

   procedure Record_Decision
     (Log : in out Log_State;
      Cmd : in     Command_Kind;
      V   : in     Decision)
   is
   begin
      Log.Data (Log.Head) := (Cmd => Cmd, Verdict => V);

      if Log.Count = Capacity then
         Log.Overflowed := True;  --  on ecrase la plus ancienne entree
      else
         Log.Count := Log.Count + 1;
      end if;

      Log.Head := (if Log.Head = Capacity - 1 then 0 else Log.Head + 1);
   end Record_Decision;

end Audit_Log;
