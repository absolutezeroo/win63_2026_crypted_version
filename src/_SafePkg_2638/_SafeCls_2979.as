package _SafePkg_2638
{
   import _SafePkg_2411._SafeCls_3764;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2979 implements IMessageParser
   {
      
      private var _SafeStr_6150:Array;
      
      private var _SafeStr_10149:String;
      
      public function _SafeCls_2979()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6150 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6150 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6150.push(new _SafeCls_3764(param1));
            _loc3_++;
         }
         _SafeStr_10149 = param1.readString();
         return true;
      }
      
      public function get achievements() : Array
      {
         return _SafeStr_6150;
      }
      
      public function get defaultCategory() : String
      {
         return _SafeStr_10149;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2979 = "_-L2I"
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafeStr_6150 = "_-C1c"
 * @identifier _SafeStr_10149 = "_-W1B"
 */
