package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3230 implements IMessageParser
   {
      
      private var _SafeStr_8431:int = 16384;
      
      private var _SafeStr_9424:int = 16383;
      
      private var _SafeStr_4556:Vector.<int>;
      
      private var _width:int = 0;
      
      private var _SafeStr_4970:int = 0;
      
      public function _SafeCls_3230()
      {
         super();
      }
      
      public static function decodeTileHeight(param1:int, param2:int) : Number
      {
         return param1 == -1 ? -1 : (param1 & param2) / 256;
      }
      
      public static function decodeIsStackingBlocked(param1:int, param2:int) : Boolean
      {
         return Boolean(param1 & param2);
      }
      
      public static function decodeIsRoomTile(param1:int) : Boolean
      {
         return param1 != -1;
      }
      
      public function decodeTileHeight(param1:int) : Number
      {
         return _SafeCls_3230.decodeTileHeight(param1,_SafeStr_9424);
      }
      
      public function decodeIsStackingBlocked(param1:int) : Boolean
      {
         return _SafeCls_3230.decodeIsStackingBlocked(param1,_SafeStr_8431);
      }
      
      public function set stackingBlockedMaskBit(param1:int) : void
      {
         _SafeStr_8431 = 1 << param1;
         _SafeStr_9424 = _SafeStr_8431 - 1;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function getTileHeight(param1:int, param2:int) : Number
      {
         if(param1 < 0 || param1 >= _width || param2 < 0 || param2 >= _SafeStr_4970)
         {
            return -1;
         }
         return decodeTileHeight(_SafeStr_4556[param2 * _width + param1]);
      }
      
      public function getStackingBlocked(param1:int, param2:int) : Boolean
      {
         if(param1 < 0 || param1 >= _width || param2 < 0 || param2 >= _SafeStr_4970)
         {
            return true;
         }
         return decodeIsStackingBlocked(_SafeStr_4556[param2 * _width + param1]);
      }
      
      public function isRoomTile(param1:int, param2:int) : Boolean
      {
         if(param1 < 0 || param1 >= _width || param2 < 0 || param2 >= _SafeStr_4970)
         {
            return false;
         }
         return decodeIsRoomTile(_SafeStr_4556[param2 * _width + param1]);
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         _width = 0;
         _SafeStr_4970 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         _width = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _SafeStr_4970 = _loc3_ / _width;
         _SafeStr_4556 = new Vector.<int>(_loc3_);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_4556[_loc2_] = param1.readShort();
            _loc2_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3230 = "_-o1L"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_8431 = "_-h1w"
 * @identifier _SafeStr_9424 = "_-X1C"
 */
