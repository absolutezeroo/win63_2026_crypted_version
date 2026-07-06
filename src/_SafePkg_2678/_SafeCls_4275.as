package _SafePkg_2678
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4275
   {
      
      private var _SafeStr_8461:Vector.<_SafeCls_4332>;
      
      private var _SafeStr_7236:String;
      
      public function _SafeCls_4275(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_7236 = param1.readString();
         if(_SafeStr_7236 == "")
         {
            _SafeStr_7236 = null;
         }
         _SafeStr_8461 = new Vector.<_SafeCls_4332>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8461.push(new _SafeCls_4332(param1));
            _loc3_++;
         }
      }
      
      public function get productOfferList() : Vector.<_SafeCls_4332>
      {
         return _SafeStr_8461;
      }
      
      public function get thumbnailUrl() : String
      {
         return _SafeStr_7236;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4275 = "_-z1e"
 * @identifier _SafeCls_4332 = "_-O1K"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafeStr_7236 = "_-I1V"
 * @identifier _SafeStr_8461 = "_-q17"
 */
