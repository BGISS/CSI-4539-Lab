pragma SPARK_Mode (On);

package Stack_SPARK is

   --  Capacite du tampon, alignee sur l'exigence du moniteur (M1) : 256 octets.
   --  (Modifie par rapport au labo 2/3, ou BUF_SIZE = 100.)
   Buffer_Size : constant := 256;

   subtype Length_T is Natural  range 0 .. Buffer_Size;
   subtype Index_T  is Positive range 1 .. Buffer_Size;

   subtype Printable is Character with
     Static_Predicate => Printable in ' ' .. '~';

   type Buffer_Array is array (Index_T) of Character;

   type Safe_Buffer is record
      Length : Length_T    := 0;
      Data   : Buffer_Array := (others => ' ');
   end record;

   function Is_Printable (C : Character) return Boolean is
     (C in Printable);

   function All_Printable (S : String) return Boolean is
     (for all K in S'Range => Is_Printable (S (K)));

   function Is_Acceptable (S : String) return Boolean is
     (S'Length <= Buffer_Size and then All_Printable (S));

   procedure Bof
     (Input    : in     String;
      Buffer   :    out Safe_Buffer;
      Accepted :    out Boolean)
   with
     Global  => null,
     Depends => (Buffer => Input, Accepted => Input),
     Post    =>
       Accepted = Is_Acceptable (Input)
         and then
       (if Accepted then
          Buffer.Length = Input'Length
            and then
          (for all K in 1 .. Input'Length =>
             Buffer.Data (K) = Input (Input'First + (K - 1))));

end Stack_SPARK;
