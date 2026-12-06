pragma SPARK_Mode (On);
package body Rate_Limiter is

   procedure Check_And_Update
     (Limiter : in out Limiter_Array;
      Id      : in     Client_Id;
      Tick    : in     Natural;
      Allowed :    out Boolean)
   is
   begin
      if Limiter (Id).Window_Tick /= Tick then
         Limiter (Id).Window_Tick := Tick;
         Limiter (Id).Count       := 0;
      end if;

      --  Plafonne a Max_Per_Sec + 1 : au-dela, on reste a cette valeur
      --  au lieu de continuer a incrementer, ce qui rend le depassement
      --  arithmetique impossible par construction.
      if Limiter (Id).Count < Max_Per_Sec + 1 then
         Limiter (Id).Count := Limiter (Id).Count + 1;
      end if;

      Allowed := Limiter (Id).Count <= Max_Per_Sec;
   end Check_And_Update;

end Rate_Limiter;
