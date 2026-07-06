package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3704 implements IMessageParser
   {
      
      private var _SafeStr_8112:Boolean;
      
      private var _furniTypeName:String;
      
      private var _SafeStr_9560:Boolean;
      
      private var _SafeStr_6678:int;
      
      private var _SafeStr_6823:int;
      
      private var _SafeStr_7308:int;
      
      public function _SafeCls_3704()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8112 = param1.readBoolean();
         _furniTypeName = param1.readString();
         _SafeStr_9560 = param1.readBoolean();
         _SafeStr_6678 = param1.readInteger();
         _SafeStr_6823 = param1.readInteger();
         _SafeStr_7308 = param1.readInteger();
         return true;
      }
      
      public function get isWallItem() : Boolean
      {
         return _SafeStr_8112;
      }
      
      public function get furniTypeName() : String
      {
         return _furniTypeName;
      }
      
      public function get buyout() : Boolean
      {
         return _SafeStr_9560;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_6678;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_6823;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3704 = "_-31I"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_6678 = "_-W1j"
 * @identifier _SafeStr_6823 = "_-E1y"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_8112 = "_-O0"
 * @identifier _SafeStr_9560 = "_-71Y"
 */
