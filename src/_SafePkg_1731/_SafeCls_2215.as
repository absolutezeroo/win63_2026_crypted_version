package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.room.utils.ColorConverter;
   import com.sulake.room.utils.IVector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2215
   {
      
      private var _SafeStr_8522:Vector.<_SafeCls_3106>;
      
      private var _SafeStr_8453:Vector.<_SafeCls_3106>;
      
      private var _SafeStr_5664:Vector.<_SafeCls_2699>;
      
      private var _SafeStr_7408:Vector.<_SafeCls_2699>;
      
      private var _SafeStr_7130:Vector.<_SafeCls_2699>;
      
      public function _SafeCls_2215(param1:IMessageDataWrapper = null)
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _SafeStr_8522 = new Vector.<_SafeCls_3106>();
         _SafeStr_8453 = new Vector.<_SafeCls_3106>();
         _SafeStr_5664 = new Vector.<_SafeCls_2699>();
         _SafeStr_7408 = new Vector.<_SafeCls_2699>();
         _SafeStr_7130 = new Vector.<_SafeCls_2699>();
         super();
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8522.push(new _SafeCls_3106(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8453.push(new _SafeCls_3106(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5664.push(new _SafeCls_2699(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7408.push(new _SafeCls_2699(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7130.push(new _SafeCls_2699(param1));
            _loc3_++;
         }
      }
      
      public function get baseParts() : Vector.<_SafeCls_3106>
      {
         return _SafeStr_8522;
      }
      
      public function get layerParts() : Vector.<_SafeCls_3106>
      {
         return _SafeStr_8453;
      }
      
      public function get badgeColors() : Vector.<_SafeCls_2699>
      {
         return _SafeStr_5664;
      }
      
      public function get guildPrimaryColors() : Vector.<_SafeCls_2699>
      {
         return _SafeStr_7408;
      }
      
      public function get guildSecondaryColors() : Vector.<_SafeCls_2699>
      {
         return _SafeStr_7130;
      }
      
      public function findMatchingPrimaryColorId(param1:int) : int
      {
         if(param1 < 0 || _SafeStr_5664.length <= 0 || _SafeStr_5664.length < param1 || _SafeStr_7408.length <= 0)
         {
            return 0;
         }
         return findClosestColor(_SafeStr_5664[param1],_SafeStr_7408);
      }
      
      public function findMatchingSecondaryColorId(param1:int) : int
      {
         if(param1 < 0 || _SafeStr_5664.length <= 0 || _SafeStr_5664.length < param1 || _SafeStr_7130.length <= 0)
         {
            return 0;
         }
         return findClosestColor(_SafeStr_5664[param1],_SafeStr_7130);
      }
      
      private function findClosestColor(param1:_SafeCls_2699, param2:Vector.<_SafeCls_2699>) : int
      {
         var _loc8_:int = 0;
         var _loc5_:IVector3d = null;
         var _loc6_:Number = NaN;
         var _loc4_:IVector3d = ColorConverter.rgb2CieLab(param1.color);
         var _loc7_:int = 0;
         var _loc3_:Number = 1.7976931348623157e+308;
         _loc8_ = 0;
         while(_loc8_ < param2.length)
         {
            _loc5_ = ColorConverter.rgb2CieLab(param2[_loc8_].color);
            _loc6_ = Math.pow(_loc4_.x - _loc5_.x,2) + Math.pow(_loc4_.y - _loc5_.y,2) + Math.pow(_loc4_.z - _loc5_.z,2);
            if(_loc6_ < _loc3_)
            {
               _loc3_ = _loc6_;
               _loc7_ = _loc8_;
            }
            _loc8_++;
         }
         return param2[_loc7_].id;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2215 = "_-Ms"
 * @identifier _SafeCls_2699 = "_-Q2D"
 * @identifier _SafeCls_3106 = "_-t6"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_5664 = "_-b1w"
 * @identifier _SafeStr_7130 = "_-N2J"
 * @identifier _SafeStr_7408 = "_-LE"
 * @identifier _SafeStr_8453 = "_-L1W"
 * @identifier _SafeStr_8522 = "_-11C"
 */
