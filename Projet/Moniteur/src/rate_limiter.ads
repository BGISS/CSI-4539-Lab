pragma SPARK_Mode (On);

package Rate_Limiter is

   Max_Clients  : constant := 16;
   Max_Per_Sec  : constant := 10;

   subtype Client_Id is Positive range 1 .. Max_Clients;

   --  Count ne depasse jamais Max_Per_Sec + 1 : au-dela, on sait deja
   --  que la limite est franchie, inutile de continuer a compter.
   subtype Count_T is Natural range 0 .. Max_Per_Sec + 1;

   type Client_State is record
      Window_Tick : Natural := 0;
      Count       : Count_T := 0;
   end record;

   type Limiter_Array is array (Client_Id) of Client_State;

   procedure Check_And_Update
     (Limiter : in out Limiter_Array;
      Id      : in     Client_Id;
      Tick    : in     Natural;
      Allowed :    out Boolean)
     with
       Global => null,
       Post   => Allowed = (Limiter (Id).Count <= Max_Per_Sec);

end Rate_Limiter;
