package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4185 implements IMessageParser
   {
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_7409:Vector.<_SafeCls_2941>;
      
      private var _SafeStr_10163:String;
      
      public function _SafeCls_4185()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7409 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         _SafeStr_6628 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _SafeStr_7409 = new Vector.<_SafeCls_2941>(0);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readString();
            _loc6_ = param1.readString();
            _loc5_ = param1.readString();
            _SafeStr_7409.push(new _SafeCls_2941(_loc2_,_loc6_,_loc5_));
            _loc4_++;
         }
         _SafeStr_10163 = param1.readString();
         return true;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get playlists() : Vector.<_SafeCls_2941>
      {
         return _SafeStr_7409;
      }
      
      public function get selectedPlaylistId() : String
      {
         return _SafeStr_10163;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2941 = "_-y11"
 * @identifier _SafeCls_4185 = "_-A1S"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_7409 = "_-O2L"
 * @identifier _SafeStr_10163 = "_-hT"
 */
