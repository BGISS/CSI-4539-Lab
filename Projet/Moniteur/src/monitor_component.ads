pragma SPARK_Mode (On);

with Monitor_Policy;
with Rate_Limiter;
with Audit_Log;

--  M6 — LE COMPOSANT réalisé comme un paquet Ada à ÉTAT MASQUÉ.
--  L'état (limiteur de débit M4 + file d'audit M3) est caché dans la PARTIE
--  PRIVÉE ; l'extérieur ne voit que l'interface d'opérations (Init, Process)
--  et des observateurs en lecture. Initialisation explicite par Init.
--  À comparer à la version impérative en C (même logique, état exposé).

package Monitor_Component with SPARK_Mode => On is

   subtype Role         is Monitor_Policy.Role;
   subtype Command_Kind is Monitor_Policy.Command_Kind;
   subtype Decision     is Monitor_Policy.Decision;
   subtype Client_Id    is Rate_Limiter.Client_Id;

   --  État du composant : MASQUÉ (défini dans la partie privée).
   type State is private;

   --  Initialisation explicite (exigence M6).
   procedure Init (S : out State);

   --  Pipeline : M1 (validation) -> M4 (débit) -> M2 (décision) -> M3 (audit).
   procedure Process
     (S      : in out State;
      Text   : in     String;
      R      : in     Role;
      Cmd    : in     Command_Kind;
      Client : in     Client_Id;
      Tick   : in     Natural;
      V      :    out  Decision);

   --  Observateurs en lecture seule (l'état reste masqué).
   function Audit_Count      (S : State) return Natural;
   function Audit_Overflowed (S : State) return Boolean;

private

   type State is record
      Limiter : Rate_Limiter.Limiter_Array :=
        (others => (Window_Tick => 0, Count => 0));
      Log     : Audit_Log.Log_State;
   end record;

   function Audit_Count (S : State) return Natural is (S.Log.Count);
   function Audit_Overflowed (S : State) return Boolean is (S.Log.Overflowed);

end Monitor_Component;
