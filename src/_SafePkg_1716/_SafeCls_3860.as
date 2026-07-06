package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3860
   {
      
      private var _images:Array;
      
      private var _SafeStr_6116:Array;
      
      public function _SafeCls_3860(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         super();
         _images = [];
         _SafeStr_6116 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _images.push(param1.readString());
            _loc3_++;
         }
         var _loc4_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _SafeStr_6116.push(param1.readString());
            _loc5_++;
         }
      }
      
      public function get images() : Array
      {
         return _images;
      }
      
      public function get texts() : Array
      {
         return _SafeStr_6116;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3860 = "_-G2A"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_6116 = "_-m1K"
 */
