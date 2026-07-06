package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3809 implements IMessageParser
   {
      
      private var _SafeStr_7430:Array;
      
      private var _SafeStr_7266:Array;
      
      private var _SafeStr_7427:Array;
      
      private var _SafeStr_7086:Array;
      
      public function _SafeCls_3809()
      {
         super();
      }
      
      private static function parseUserMove(param1:IMessageDataWrapper) : _SafeCls_3595
      {
         var _loc3_:Number = param1.readInteger();
         var _loc4_:Number = param1.readInteger();
         var _loc10_:Number = param1.readInteger();
         var _loc9_:Number = param1.readInteger();
         var _loc5_:Number = Number(param1.readString());
         var _loc8_:Number = Number(param1.readString());
         var _loc6_:Number = param1.readInteger();
         var _loc13_:Number = param1.readInteger();
         var _loc2_:Number = param1.readInteger();
         var _loc11_:Number = param1.readInteger();
         var _loc7_:Number = param1.readInteger();
         var _loc12_:Number = NaN;
         if(param1.readBoolean())
         {
            _loc12_ = param1.readInteger();
         }
         return new _SafeCls_3595(_loc6_,new Vector3d(_loc3_,_loc4_,_loc5_),new Vector3d(_loc10_,_loc9_,_loc8_),_loc13_ == 0 ? "mv" : "sld",_loc2_,_loc11_,_loc7_,_loc12_);
      }
      
      private static function parseFurniMove(param1:IMessageDataWrapper) : _SafeCls_2481
      {
         var _loc3_:Number = param1.readInteger();
         var _loc4_:Number = param1.readInteger();
         var _loc10_:Number = param1.readInteger();
         var _loc8_:Number = param1.readInteger();
         var _loc5_:Number = Number(param1.readString());
         var _loc7_:Number = Number(param1.readString());
         var _loc6_:Number = param1.readInteger();
         var _loc2_:Number = param1.readInteger();
         var _loc9_:Number = param1.readInteger();
         var _loc11_:Number = NaN;
         if(param1.readBoolean())
         {
            _loc11_ = param1.readInteger();
         }
         var _loc12_:Number = NaN;
         if(param1.readBoolean())
         {
            _loc12_ = param1.readInteger();
         }
         return new _SafeCls_2481(_loc6_,new Vector3d(_loc3_,_loc4_,_loc5_),new Vector3d(_loc10_,_loc8_,_loc7_),_loc2_,_loc9_,_loc11_,_loc12_);
      }
      
      private static function parseWallItemMove(param1:IMessageDataWrapper) : _SafeCls_3201
      {
         var _loc4_:Number = param1.readInteger();
         var _loc6_:Boolean = param1.readBoolean();
         var _loc10_:int = param1.readInteger();
         var _loc9_:int = param1.readInteger();
         var _loc7_:int = param1.readInteger();
         var _loc8_:int = param1.readInteger();
         var _loc5_:int = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         var _loc11_:int = param1.readInteger();
         var _loc12_:int = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         return new _SafeCls_3201(_loc4_,_loc6_,_loc10_,_loc9_,_loc7_,_loc8_,_loc5_,_loc2_,_loc11_,_loc12_,_loc3_);
      }
      
      private static function parseUserDirUpdate(param1:IMessageDataWrapper) : _SafeCls_3917
      {
         var _loc3_:Number = param1.readInteger();
         var _loc2_:Number = param1.readInteger();
         var _loc4_:Number = param1.readInteger();
         return new _SafeCls_3917(_loc3_,_loc2_,_loc4_);
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7430 = [];
         _SafeStr_7266 = [];
         _SafeStr_7427 = [];
         _SafeStr_7086 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7430 = [];
         _SafeStr_7266 = [];
         _SafeStr_7427 = [];
         _SafeStr_7086 = [];
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readInteger();
            switch(_loc3_)
            {
               case 0:
                  _SafeStr_7430.push(parseUserMove(param1));
                  break;
               case 1:
                  _SafeStr_7266.push(parseFurniMove(param1));
                  break;
               case 2:
                  _SafeStr_7427.push(parseWallItemMove(param1));
                  break;
               case 3:
                  _SafeStr_7086.push(parseUserDirUpdate(param1));
            }
            _loc4_++;
         }
         return true;
      }
      
      public function get userMoves() : Array
      {
         return _SafeStr_7430;
      }
      
      public function get furniMoves() : Array
      {
         return _SafeStr_7266;
      }
      
      public function get wallItemMoves() : Array
      {
         return _SafeStr_7427;
      }
      
      public function get userDirectionUpdates() : Array
      {
         return _SafeStr_7086;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2481 = "_-C1F"
 * @identifier _SafeCls_3201 = "_-b3"
 * @identifier _SafeCls_3595 = "_-i17"
 * @identifier _SafeCls_3809 = "_-c1d"
 * @identifier _SafeCls_3917 = "_-N2L"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7086 = "_-j1f"
 * @identifier _SafeStr_7266 = "_-dB"
 * @identifier _SafeStr_7427 = "_-Q0"
 * @identifier _SafeStr_7430 = "_-a2W"
 */
