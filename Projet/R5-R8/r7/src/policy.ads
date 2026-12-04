pragma SPARK_Mode (On);

package Policy is

   --  Zones du réseau segmenté
   type Zone is (Ext, Int);

   --  Protocoles pertinents pour la politique
   type Protocol is (Proto_TCP, Proto_UDP, Proto_ICMP, Proto_Other);

   --  État du suivi de connexions (conntrack).
   type Conn_State is (New_Conn, Established, Related, Invalid);

   --  Port de destination
   type Port_Type is range 0 .. 65535;

   --  Décision rendue par la politique
   type Decision is (Allow, Deny);


   type Request is record
      Src_Zone   : Zone;
      Dst_Zone   : Zone;
      Dst_Is_Srv : Boolean;      --  destination -> serveur publie (192.168.60.5)
      Proto      : Protocol;
      Dst_Port   : Port_Type;
      State      : Conn_State;
   end record;

   --  P4 — retour de session (dans les deux sens)
   function Allows_Return (R : Request) return Boolean is
     (R.State = Established or else R.State = Related);

   --  P2 — service publié : EXT -> serveur:23/tcp, connexion nouvelle
   function Allows_Published_Service (R : Request) return Boolean is
     (R.Src_Zone = Ext and then R.Dst_Zone = Int and then R.Dst_Is_Srv
      and then R.Proto = Proto_TCP and then R.Dst_Port = 23
      and then R.State = New_Conn);

   --  P3 — sortie interne : INT -> EXT, connexion nouvelle
   function Allows_Internal_Egress (R : Request) return Boolean is
     (R.Src_Zone = Int and then R.Dst_Zone = Ext
      and then R.State = New_Conn);

   --  Union de la liste blanche (P2 OU P3 OU P4)
   function Is_Allowed_By_Policy (R : Request) return Boolean is
     (Allows_Return (R)
      or else Allows_Published_Service (R)
      or else Allows_Internal_Egress (R));

   function Decide (R : Request) return Decision
     with
       Global => null,
       Post   =>
         (if not Is_Allowed_By_Policy (R) then Decide'Result = Deny)
           and then
         (if Decide'Result = Allow then Is_Allowed_By_Policy (R));

end Policy;
