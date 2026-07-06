package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_2808;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data._SafeCls_2295;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4400
   {
      
      public function _SafeCls_4400()
      {
         super();
      }
      
      public static function parseObjectData(param1:IMessageDataWrapper) : _SafeCls_2808
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:int = param1.readInteger();
         var _loc5_:_SafeCls_2808 = new _SafeCls_2808(_loc2_);
         var _loc3_:int = param1.readInteger();
         _loc5_.type = _loc3_;
         _loc5_.x = param1.readInteger();
         _loc5_.y = param1.readInteger();
         _loc5_.dir = param1.readInteger() % 8 * 45;
         _loc5_.z = Number(param1.readString());
         _loc5_.sizeZ = Number(param1.readString());
         _loc5_.extra = param1.readInteger();
         _loc5_.data = parseStuffData(param1);
         var _loc4_:Number = parseFloat(_loc5_.data.getLegacyString());
         if(!isNaN(_loc4_))
         {
            _loc5_.state = int(_loc5_.data.getLegacyString());
         }
         _loc5_.expiryTime = param1.readInteger();
         _loc5_.usagePolicy = param1.readInteger();
         _loc5_.ownerId = param1.readInteger();
         if(_loc3_ < 0)
         {
            _loc5_.staticClass = param1.readString();
         }
         return _loc5_;
      }
      
      public static function parseStuffData(param1:IMessageDataWrapper) : IStuffData
      {
         var _loc3_:int = param1.readInteger();
         var _loc2_:IStuffData = _SafeCls_2295.getStuffDataWrapperForType(_loc3_);
         _loc2_.initializeFromIncomingMessage(param1);
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2295 = "_-O2p"
 * @identifier _SafeCls_2808 = "_-B1n"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 */
