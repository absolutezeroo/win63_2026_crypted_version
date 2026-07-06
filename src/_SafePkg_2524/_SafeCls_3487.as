package _SafePkg_2524
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3487 implements IMessageParser
   {
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_7089:Array;
      
      private var _SafeStr_7263:Array;
      
      public function _SafeCls_3487()
      {
         super();
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get allCommands() : Array
      {
         return _SafeStr_7089;
      }
      
      public function get enabledCommands() : Array
      {
         return _SafeStr_7263;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7746 = -1;
         _SafeStr_7089 = null;
         _SafeStr_7263 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7746 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _SafeStr_7089 = [];
         while(_loc3_-- > 0)
         {
            _SafeStr_7089.push(param1.readInteger());
         }
         var _loc2_:int = param1.readInteger();
         _SafeStr_7263 = [];
         while(_loc2_-- > 0)
         {
            _SafeStr_7263.push(param1.readInteger());
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3487 = "_-P1u"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_7089 = "_-HA"
 * @identifier _SafeStr_7263 = "_-GC"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
