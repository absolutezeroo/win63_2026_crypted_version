package _SafePkg_2538
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredRoomStatsData
   {
      
      private var _SafeStr_9170:Number;
      
      private var _SafeStr_9159:Number;
      
      private var _SafeStr_8986:Boolean;
      
      private var _SafeStr_10115:int;
      
      private var _SafeStr_10083:int;
      
      private var _SafeStr_8806:int;
      
      private var _SafeStr_9658:int;
      
      private var _SafeStr_9292:int;
      
      private var _SafeStr_9125:int;
      
      private var _SafeStr_9442:int;
      
      private var _SafeStr_9273:int;
      
      private var _SafeStr_9957:int;
      
      private var _SafeStr_9095:int;
      
      public function WiredRoomStatsData(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9170 = param1.readDouble();
         _SafeStr_9159 = param1.readDouble();
         _SafeStr_8986 = param1.readBoolean();
         _SafeStr_10115 = param1.readInteger();
         _SafeStr_10083 = param1.readInteger();
         _SafeStr_8806 = param1.readInteger();
         _SafeStr_9658 = param1.readInteger();
         _SafeStr_9292 = param1.readInteger();
         _SafeStr_9125 = param1.readInteger();
         _SafeStr_9442 = param1.readInteger();
         _SafeStr_9273 = param1.readInteger();
         _SafeStr_9957 = param1.readInteger();
         _SafeStr_9095 = param1.readInteger();
      }
      
      public function get executionCost() : Number
      {
         return _SafeStr_9170;
      }
      
      public function get executionCostCap() : Number
      {
         return _SafeStr_9159;
      }
      
      public function get isHeavy() : Boolean
      {
         return _SafeStr_8986;
      }
      
      public function get floorItemCount() : int
      {
         return _SafeStr_10115;
      }
      
      public function get floorItemCap() : int
      {
         return _SafeStr_10083;
      }
      
      public function get wallItemCount() : int
      {
         return _SafeStr_8806;
      }
      
      public function get wallItemCap() : int
      {
         return _SafeStr_9658;
      }
      
      public function get permanentFurniVariables() : int
      {
         return _SafeStr_9292;
      }
      
      public function get maxPermanentFurniVariables() : int
      {
         return _SafeStr_9125;
      }
      
      public function get permanentUserVariables() : int
      {
         return _SafeStr_9442;
      }
      
      public function get maxPermanentUserVariables() : int
      {
         return _SafeStr_9273;
      }
      
      public function get permanentGlobalVariables() : int
      {
         return _SafeStr_9957;
      }
      
      public function get maxPermanentGlobalVariables() : int
      {
         return _SafeStr_9095;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_8806 = "_-he"
 * @identifier _SafeStr_8986 = "_-G1U"
 * @identifier _SafeStr_9095 = "_-31G"
 * @identifier _SafeStr_9125 = "_-mC"
 * @identifier _SafeStr_9159 = "_-V"
 * @identifier _SafeStr_9170 = "_-Wr"
 * @identifier _SafeStr_9273 = "_-52G"
 * @identifier _SafeStr_9292 = "_-Uj"
 * @identifier _SafeStr_9442 = "_-828"
 * @identifier _SafeStr_9658 = "_-71M"
 * @identifier _SafeStr_9957 = "_-Y2t"
 * @identifier _SafeStr_10083 = "_-Q1b"
 * @identifier _SafeStr_10115 = "_-c1r"
 */
