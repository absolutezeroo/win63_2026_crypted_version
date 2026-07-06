package _SafePkg_2152
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3608 implements IMessageParser
   {
      
      private var _SafeStr_7859:int;
      
      private var _SafeStr_8196:int;
      
      private var _SafeStr_8185:Boolean;
      
      public function _SafeCls_3608()
      {
         super();
      }
      
      public function get openHour() : int
      {
         return _SafeStr_7859;
      }
      
      public function get openMinute() : int
      {
         return _SafeStr_8196;
      }
      
      public function get userThrownOutAtClose() : Boolean
      {
         return _SafeStr_8185;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7859 = 0;
         _SafeStr_8196 = 0;
         _SafeStr_8185 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7859 = param1.readInteger();
         _SafeStr_8196 = param1.readInteger();
         _SafeStr_8185 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3608 = "_-zJ"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_7859 = "_-22d"
 * @identifier _SafeStr_8185 = "_-O1c"
 * @identifier _SafeStr_8196 = "_-FG"
 */
