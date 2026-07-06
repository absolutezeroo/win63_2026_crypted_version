package _SafePkg_1869
{
   import _SafePkg_1759._SafeCls_4212;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4255 implements IMessageParser
   {
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_8751:Array;
      
      public function _SafeCls_4255()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4597 = 0;
         _SafeStr_8751 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_4212 = null;
         _SafeStr_4597 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new _SafeCls_4212(param1);
            _SafeStr_8751.push(_loc2_);
            _loc4_++;
         }
         return true;
      }
      
      public function get outfits() : Array
      {
         return _SafeStr_8751;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4212 = "_-024"
 * @identifier _SafeCls_4255 = "_-1H"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_8751 = "_-KJ"
 */
