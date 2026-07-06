package _SafePkg_2875
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4415 implements IMessageParser
   {
      
      private var _SafeStr_8614:Array;
      
      public function _SafeCls_4415()
      {
         super();
      }
      
      public function get occupiedTiles() : Array
      {
         return _SafeStr_8614;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8614 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readInteger();
            _loc5_ = param1.readInteger();
            _SafeStr_8614.push({
               "x":_loc4_,
               "y":_loc5_
            });
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4415 = "_-p1q"
 * @identifier _SafePkg_2875 = "_-b7"
 * @identifier _SafeStr_8614 = "_-F2p"
 */
