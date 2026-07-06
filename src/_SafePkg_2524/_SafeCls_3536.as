package _SafePkg_2524
{
   import _SafePkg_2554._SafeCls_3943;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3536 implements IMessageParser
   {
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_5337:_SafeCls_3943;
      
      private var _SafeStr_9106:Boolean;
      
      private var _SafeStr_8830:Boolean;
      
      public function _SafeCls_3536()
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
      
      public function get figureData() : _SafeCls_3943
      {
         return _SafeStr_5337;
      }
      
      public function get hasSaddle() : Boolean
      {
         return _SafeStr_9106;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_8830;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7722 = param1.readInteger();
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_5337 = new _SafeCls_3943(param1);
         _SafeStr_9106 = param1.readBoolean();
         _SafeStr_8830 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3536 = "_-T1I"
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_5337 = "_-q1r"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_9106 = "_-L1M"
 */
