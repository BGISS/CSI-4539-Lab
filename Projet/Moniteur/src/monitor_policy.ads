pragma SPARK_Mode (On);

package Monitor_Policy is

   --  Roles connus (INVENTE — a adapter selon vos besoins)
   type Role is (Admin, Operator, Guest);

   --  Commandes reconnues par le moniteur (INVENTE)
   --  Unknown represente toute entree qui ne correspond a aucune commande
   --  de la liste blanche : c'est la traduction de "absente de la liste
   --  blanche" pour une commande non reconnue du tout.
   type Command_Kind is (View_Status, List_Logs, Set_Config, Shutdown, Unknown);

   type Decision is (Allow, Deny);

   type Request is record
      Client_Role : Role;
      Cmd         : Command_Kind;
   end record;

   --  Mappage role -> commandes autorisees (INVENTE, table fixe)
   function Role_Allows (R : Role; Cmd : Command_Kind) return Boolean is
     (case R is
        when Guest    => Cmd = View_Status,
        when Operator => Cmd in View_Status | List_Logs,
        when Admin    => Cmd in View_Status | List_Logs | Set_Config | Shutdown);

   --  Liste blanche : une commande Unknown n'est jamais autorisee,
   --  quel que soit le role.
   function Is_Allowed_By_Policy (R : Request) return Boolean is
     (R.Cmd /= Unknown and then Role_Allows (R.Client_Role, R.Cmd));

   function Decide (R : Request) return Decision
     with
       Global => null,
       Post   =>
         (if not Is_Allowed_By_Policy (R) then Decide'Result = Deny)
           and then
         (if Decide'Result = Allow then Is_Allowed_By_Policy (R));

end Monitor_Policy;
