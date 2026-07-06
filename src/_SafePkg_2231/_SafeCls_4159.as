package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4159 implements _SafeCls_47
   {
      
      private var _SafeStr_7551:String;
      
      private var _SafeStr_4957:int;
      
      private var _SafeStr_8186:int;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_4159(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7551 = param1.readString();
         _SafeStr_4957 = param1.readInteger();
         _SafeStr_8186 = param1.readInteger();
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         _SafeStr_7551 = "";
         _SafeStr_4957 = -1;
         _SafeStr_8186 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get pattern() : String
      {
         return _SafeStr_7551;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get endIndex() : int
      {
         return _SafeStr_8186;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_4159 = "_-Q1"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4957 = "_-L12"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7551 = "_-bt"
 * @identifier _SafeStr_8186 = "_-I1J"
 */
