package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4178 implements IMessageParser
   {
      
      private var _SafeStr_6662:Dictionary;
      
      public function _SafeCls_4178()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6662)
         {
            _SafeStr_6662 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6662 = new Dictionary();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6662[param1.readInteger()] = param1.readString();
            _loc3_++;
         }
         return true;
      }
      
      public function get accounts() : Dictionary
      {
         return _SafeStr_6662;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4178 = "_-Y2B"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_6662 = "_-bh"
 */
