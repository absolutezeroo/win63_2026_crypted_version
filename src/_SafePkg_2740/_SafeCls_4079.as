package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4079 implements IMessageParser
   {
      
      private var _SafeStr_7576:String;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_8797:int;
      
      public function _SafeCls_4079()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7576 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7576 = param1.readString();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_8797 = param1.readInteger();
         return true;
      }
      
      public function get talentTrackName() : String
      {
         return _SafeStr_7576;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get maxLevel() : int
      {
         return _SafeStr_8797;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4079 = "_-01y"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7576 = "_-V2s"
 * @identifier _SafeStr_8797 = "_-r12"
 */
