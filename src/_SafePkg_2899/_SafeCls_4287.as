package _SafePkg_2899
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4287 implements IMessageParser
   {
      
      private var _SafeStr_8191:int;
      
      private var _officialSongId:String;
      
      public function _SafeCls_4287()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8191 = 0;
         _officialSongId = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _officialSongId = param1.readString();
         _SafeStr_8191 = param1.readInteger();
         return true;
      }
      
      public function get songId() : int
      {
         return _SafeStr_8191;
      }
      
      public function get officialSongId() : String
      {
         return _officialSongId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4287 = "_-12u"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_8191 = "_-G1R"
 */
