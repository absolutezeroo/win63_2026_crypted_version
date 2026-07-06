package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3181 implements IMessageParser
   {
      
      public static const _SafeStr_10620:int = 0;
      
      public static const _SafeStr_11674:int = 1;
      
      private var _SafeStr_6204:int;
      
      private var _SafeStr_10241:int;
      
      public function _SafeCls_3181()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_6204 = param1.readInteger();
         this._SafeStr_10241 = param1.readInteger();
         return true;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
      
      public function get roomLimit() : int
      {
         return _SafeStr_10241;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3181 = "_-d1c"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_10241 = "_-fm"
 * @identifier _SafeStr_10620 = "_-r13"
 * @identifier _SafeStr_11674 = "_-12T"
 */
