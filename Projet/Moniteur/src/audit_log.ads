pragma SPARK_Mode (On);
with Monitor_Policy; use Monitor_Policy;

package Audit_Log is

   Capacity : constant := 256;
   subtype Log_Index is Natural range 0 .. Capacity - 1;

   type Entry_Kind is record
      Cmd      : Command_Kind;
      Verdict  : Decision;
   end record;

   type Log_Array is array (Log_Index) of Entry_Kind;

   type Log_State is record
      Data       : Log_Array;
      Head       : Log_Index := 0;   --  prochaine position d'ecriture
      Count      : Natural range 0 .. Capacity := 0;
      Overflowed : Boolean := False; --  signale tout debordement, jamais remis a False ici
   end record;

   procedure Record_Decision
     (Log   : in out Log_State;
      Cmd   : in     Command_Kind;
      V     : in     Decision)
     with
       Global => null,
       Post   =>
         --  Une entree est TOUJOURS ecrite, meme en debordement
         --  (perte silencieuse interdite : on l'ecrase mais on le signale).
         (if Log.Count'Old = Capacity then Log.Overflowed)
           and then
         Log.Data (Log.Head'Old) = (Cmd => Cmd, Verdict => V);

end Audit_Log;
