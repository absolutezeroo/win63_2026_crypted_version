package _SafePkg_2166
{
   import _SafePkg_2005.PrizeLevelMessageData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2243 implements IMessageParser
   {
      
      private var _SafeStr_8733:Array;
      
      public function _SafeCls_2243()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _SafeStr_8733 = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8733.push(new PrizeLevelMessageData(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get prizeLevels() : Array
      {
         return _SafeStr_8733;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2243 = "_-Ui"
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafePkg_2166 = "_-6a"
 * @identifier _SafeStr_8733 = "_-C18"
 */
