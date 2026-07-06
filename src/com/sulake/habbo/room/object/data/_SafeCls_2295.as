package com.sulake.habbo.room.object.data
{
   import com.sulake.habbo.room.IStuffData;
   
   public class _SafeCls_2295
   {
      
      public function _SafeCls_2295()
      {
         super();
      }
      
      public static function getStuffDataWrapperForType(param1:int) : IStuffData
      {
         var _loc3_:int = param1 & 0xFF;
         var _loc2_:IStuffData = null;
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new _SafeCls_1945() as IStuffData;
               break;
            case 1:
               _loc2_ = new MapStuffData() as IStuffData;
               break;
            case 2:
               _loc2_ = new StringArrayStuffData() as IStuffData;
               break;
            case 3:
               _loc2_ = new _SafeCls_2692() as IStuffData;
               break;
            case 4:
               _loc2_ = new EmptyStuffData() as IStuffData;
               break;
            case 5:
               _loc2_ = new _SafeCls_3629() as IStuffData;
               break;
            case 6:
               _loc2_ = new _SafeCls_3174() as IStuffData;
               break;
            case 7:
               _loc2_ = new _SafeCls_3472() as IStuffData;
         }
         if(_loc2_ != null)
         {
            _loc2_.flags = param1 & 0xFF00;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1945 = "_-r6"
 * @identifier _SafeCls_2295 = "_-O2p"
 * @identifier _SafeCls_2692 = "_-Ry"
 * @identifier _SafeCls_3174 = "_-81N"
 * @identifier _SafeCls_3472 = "_-I2X"
 * @identifier _SafeCls_3629 = "_-32T"
 */
