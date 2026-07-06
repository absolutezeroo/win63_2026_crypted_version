package _SafePkg_2942
{
   import _SafePkg_2554._SafeCls_3943;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3697 implements IMessageParser
   {
      
      private var _SafeStr_4841:int = -1;
      
      private var _SafeStr_5337:_SafeCls_3943;
      
      public function _SafeCls_3697()
      {
         super();
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get figureData() : _SafeCls_3943
      {
         return _SafeStr_5337;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4841 = -1;
         _SafeStr_5337 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4841 = param1.readInteger();
         if(!param1.bytesAvailable)
         {
            return true;
         }
         _SafeStr_5337 = new _SafeCls_3943(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3697 = "_-Js"
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5337 = "_-q1r"
 */
