package _SafePkg_2975
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3656 implements IMessageParser
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_7909:int;
      
      private var _SafeStr_7633:int;
      
      private var _SafeStr_9454:Boolean;
      
      public function _SafeCls_3656()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4778 = 0;
         _SafeStr_7909 = 0;
         _SafeStr_7633 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_7909 = param1.readInteger();
         _SafeStr_7633 = param1.readInteger();
         _SafeStr_9454 = param1.readBoolean();
         return true;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get subType() : int
      {
         return _SafeStr_7909;
      }
      
      public function get duration() : int
      {
         return _SafeStr_7633;
      }
      
      public function get isPermanent() : Boolean
      {
         return _SafeStr_9454;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3656 = "_-E1p"
 * @identifier _SafePkg_2975 = "_-F1t"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_7633 = "_-K19"
 * @identifier _SafeStr_7909 = "_-Y1W"
 * @identifier _SafeStr_9454 = "_-v1m"
 */
