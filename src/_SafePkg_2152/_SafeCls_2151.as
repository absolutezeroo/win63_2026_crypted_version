package _SafePkg_2152
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2151 implements IMessageParser
   {
      
      private var _isOpen:Boolean;
      
      private var _SafeStr_8047:Boolean;
      
      private var _SafeStr_8263:Boolean;
      
      public function _SafeCls_2151()
      {
         super();
      }
      
      public function get isOpen() : Boolean
      {
         return _isOpen;
      }
      
      public function get onShutDown() : Boolean
      {
         return _SafeStr_8047;
      }
      
      public function get isAuthenticHabbo() : Boolean
      {
         return _SafeStr_8263;
      }
      
      public function flush() : Boolean
      {
         _isOpen = false;
         _SafeStr_8047 = false;
         _SafeStr_8263 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _isOpen = param1.readBoolean();
         _SafeStr_8047 = param1.readBoolean();
         if(param1.bytesAvailable)
         {
            _SafeStr_8263 = param1.readBoolean();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2151 = "_-52R"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_8047 = "_-p1A"
 * @identifier _SafeStr_8263 = "_-q1g"
 */
