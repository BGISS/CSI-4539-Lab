pragma SPARK_Mode (On);

with Stack_SPARK;

package body Monitor_Component with SPARK_Mode => On is

   procedure Init (S : out State) is
   begin
      S.Limiter := (others => (Window_Tick => 0, Count => 0));
      S.Log :=
        (Data       => (others => (Cmd     => Monitor_Policy.Unknown,
                                    Verdict => Monitor_Policy.Deny)),
         Head       => 0,
         Count      => 0,
         Overflowed => False);
   end Init;

   procedure Process
     (S      : in out State;
      Text   : in     String;
      R      : in     Role;
      Cmd    : in     Command_Kind;
      Client : in     Client_Id;
      Tick   : in     Natural;
      V      :    out  Decision)
   is
      Buffer   : Stack_SPARK.Safe_Buffer;
      Accepted : Boolean;
      Allowed  : Boolean;
      Req      : Monitor_Policy.Request;
   begin
      --  M1 — validation d'entrée
      Stack_SPARK.Bof (Text, Buffer, Accepted);
      pragma Unreferenced (Buffer);
      if not Accepted then
         V := Monitor_Policy.Deny;
         Audit_Log.Record_Decision (S.Log, Cmd, Monitor_Policy.Deny);
         return;
      end if;

      --  M4 — limite de débit
      Rate_Limiter.Check_And_Update (S.Limiter, Client, Tick, Allowed);
      if not Allowed then
         V := Monitor_Policy.Deny;
         Audit_Log.Record_Decision (S.Log, Cmd, Monitor_Policy.Deny);
         return;
      end if;

      --  M2 — décision
      Req := (Client_Role => R, Cmd => Cmd);
      V   := Monitor_Policy.Decide (Req);

      --  M3 — audit
      Audit_Log.Record_Decision (S.Log, Cmd, V);
   end Process;

end Monitor_Component;
