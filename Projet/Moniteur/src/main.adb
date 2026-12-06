pragma SPARK_Mode (Off);  --  le harnais de test n'a pas besoin d'etre en SPARK

with Ada.Text_IO; use Ada.Text_IO;
with Stack_SPARK;     use Stack_SPARK;
with Monitor_Policy;  use Monitor_Policy;
with Audit_Log;       use Audit_Log;
with Rate_Limiter;    use Rate_Limiter;

procedure Main is
   Buffer   : Safe_Buffer;
   Accepted : Boolean;

   Log      : Log_State;
   Limiter  : Limiter_Array := (others => (Window_Tick => 0, Count => 0));

   Allowed_Rate : Boolean;

   procedure Try (Text : String; R : Role; Cmd : Command_Kind; Client : Client_Id; Tick : Natural) is
      Req : Request;
      V   : Decision;
   begin
      --  Etape M1
      Bof (Text, Buffer, Accepted);
      if not Accepted then
         Put_Line ("REJETE a M1 (longueur ou caracteres) : """ & Text & """");
         Record_Decision (Log, Cmd, Deny);
         return;
      end if;

      --  Etape M4
      Check_And_Update (Limiter, Client, Tick, Allowed_Rate);
      if not Allowed_Rate then
         Put_Line ("REJETE a M4 (debit depasse) pour client" & Client_Id'Image (Client));
         Record_Decision (Log, Cmd, Deny);
         return;
      end if;

      --  Etape M2
      Req := (Client_Role => R, Cmd => Cmd);
      V   := Decide (Req);
      Put_Line ("Decision pour """ & Text & """ : " & Decision'Image (V));

      --  Etape M3
      Record_Decision (Log, Cmd, V);
   end Try;

begin
   Try ("view_status", Guest, View_Status, 1, 1);
   Try ("shutdown",    Guest, Shutdown,    1, 1);
   Try ("shutdown",    Admin, Shutdown,    2, 1);

   Put_Line ("Nombre d'entrees au journal : " & Natural'Image (Log.Count));
   Put_Line ("Debordement signale : " & Boolean'Image (Log.Overflowed));
end Main;
