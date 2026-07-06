package _SafePkg_2524
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2830 implements IMessageParser
   {
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_6012:int;
      
      public function _SafeCls_2830()
      {
         super();
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7722 = param1.readInteger();
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_6012 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2830 = "_-4d"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
