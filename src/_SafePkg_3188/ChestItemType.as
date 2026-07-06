package _SafePkg_3188
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class ChestItemType
   {
      
      private var _SafeStr_8112:Boolean;
      
      private var _SafeStr_8605:int;
      
      private var _SafeStr_8556:String;
      
      public function ChestItemType(param1:Boolean, param2:int, param3:String)
      {
         super();
         _SafeStr_8112 = param1;
         _SafeStr_8605 = param2;
         _SafeStr_8556 = param3;
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : ChestItemType
      {
         var _loc3_:Boolean = param1.readBoolean();
         var _loc4_:int = param1.readInteger();
         var _loc2_:String = param1.readString();
         return new ChestItemType(_loc3_,_loc4_,_loc2_ == "" ? null : _loc2_);
      }
      
      public function get isWallItem() : Boolean
      {
         return _SafeStr_8112;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get legacyPosterId() : String
      {
         return _SafeStr_8556 == null ? "" : _SafeStr_8556;
      }
      
      public function addToComposer(param1:Array) : void
      {
         param1.push(_SafeStr_8112);
         param1.push(_SafeStr_8605);
         param1.push(legacyPosterId);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_8112 = "_-O0"
 * @identifier _SafeStr_8556 = "_-U1M"
 * @identifier _SafeStr_8605 = "_-mJ"
 */
