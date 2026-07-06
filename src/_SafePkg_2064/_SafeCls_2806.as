package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_3747;
   import _SafePkg_2008._SafeCls_3928;
   import _SafePkg_2008._SafeCls_2503;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2806 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3747;
      
      private var _SafeStr_8340:_SafeCls_3928;
      
      private var _promotedRooms:_SafeCls_2503;
      
      public function _SafeCls_2806()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_3747(param1);
         var _loc2_:int = param1.readInteger();
         if(_loc2_ > 0)
         {
            _SafeStr_8340 = new _SafeCls_3928(param1);
         }
         _promotedRooms = new _SafeCls_2503(param1);
         return true;
      }
      
      public function get data() : _SafeCls_3747
      {
         return _SafeStr_4556;
      }
      
      public function get adRoom() : _SafeCls_3928
      {
         return _SafeStr_8340;
      }
      
      public function get promotedRooms() : _SafeCls_2503
      {
         return _promotedRooms;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2503 = "_-b1k"
 * @identifier _SafeCls_2806 = "_-2e"
 * @identifier _SafeCls_3747 = "_-11s"
 * @identifier _SafeCls_3928 = "_-J2b"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_8340 = "_-P2G"
 */
