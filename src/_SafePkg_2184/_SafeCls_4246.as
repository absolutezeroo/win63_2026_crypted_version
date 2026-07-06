package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4246 implements IMessageParser
   {
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_6120:int;
      
      public function _SafeCls_4246()
      {
         super();
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get habbiconId() : int
      {
         return _SafeStr_6120;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7722 = 0;
         _SafeStr_6120 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7722 = param1.readInteger();
         _SafeStr_6120 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4246 = "_-Z2J"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_6120 = "_-75"
 * @identifier _SafeStr_7722 = "_-Ic"
 */
