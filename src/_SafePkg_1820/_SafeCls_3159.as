package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3159 implements IMessageParser
   {
      
      private var _SafeStr_8008:int;
      
      private var _SafeStr_8599:int;
      
      private var _isAmbassador:Boolean;
      
      public function _SafeCls_3159()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8008 = param1.readInteger();
         _SafeStr_8599 = param1.readInteger();
         _isAmbassador = param1.readBoolean();
         return true;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get securityLevel() : int
      {
         return _SafeStr_8599;
      }
      
      public function get isAmbassador() : Boolean
      {
         return _isAmbassador;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3159 = "_-q1w"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8599 = "_-G22"
 */
