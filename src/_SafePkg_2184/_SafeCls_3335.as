package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3335 implements IMessageParser
   {
      
      private var _SafeStr_4556:IMessageDataWrapper;
      
      private var _count:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _SafeStr_4717:int;
      
      private var _SafeStr_8431:int = 16384;
      
      private var _SafeStr_9424:int = 16383;
      
      public function _SafeCls_3335()
      {
         super();
      }
      
      public function set stackingBlockedMaskBit(param1:int) : void
      {
         _SafeStr_8431 = 1 << param1;
         _SafeStr_9424 = _SafeStr_8431 - 1;
      }
      
      public function next() : Boolean
      {
         if(_count == 0)
         {
            return false;
         }
         _count = _count - 1;
         _SafeStr_4555 = _SafeStr_4556.readByte();
         _SafeStr_4557 = _SafeStr_4556.readByte();
         _SafeStr_4717 = _SafeStr_4556.readShort();
         return true;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get tileHeight() : Number
      {
         return _SafeCls_3230.decodeTileHeight(_SafeStr_4717,_SafeStr_9424);
      }
      
      public function get isStackingBlocked() : Boolean
      {
         return _SafeCls_3230.decodeIsStackingBlocked(_SafeStr_4717,_SafeStr_8431);
      }
      
      public function get isRoomTile() : Boolean
      {
         return _SafeCls_3230.decodeIsRoomTile(_SafeStr_4717);
      }
      
      public function flush() : Boolean
      {
         _count = 0;
         _SafeStr_4556 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4556 = param1;
         _count = param1.readByte();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3230 = "_-o1L"
 * @identifier _SafeCls_3335 = "_-Z2g"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_8431 = "_-h1w"
 * @identifier _SafeStr_9424 = "_-X1C"
 */
