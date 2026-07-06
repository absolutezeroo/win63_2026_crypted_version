package _SafePkg_1810
{
   import _SafePkg_2554._SafeCls_3943;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3586 implements IMessageParser
   {
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_9619:String;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_5337:_SafeCls_3943;
      
      public function _SafeCls_3586()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_9619 = param1.readString();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_5337 = new _SafeCls_3943(param1);
         return true;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get petName() : String
      {
         return _SafeStr_9619;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get figureData() : _SafeCls_3943
      {
         return _SafeStr_5337;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3586 = "_-Q14"
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_5337 = "_-q1r"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_9619 = "_-cq"
 */
