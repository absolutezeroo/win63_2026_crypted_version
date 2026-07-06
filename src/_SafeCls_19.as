package
{
   import flash.display.Sprite;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   
   public class _SafeCls_19 extends Sprite
   {
      
      private static var _SafeStr_33:int;
      
      private static var _SafeStr_32:Class = _SafeCls_21;
      
      private static var _SafeStr_31:Class = _SafeCls_23;
      
      private static var _SafeStr_30:Class = _SafeCls_20;
      
      private static var _SafeStr_29:Array = new Array();
      
      private static var _SafeStr_27:Array = new Array();
      
      private static var _SafeStr_28:Boolean = false;
      
      public function _SafeCls_19()
      {
         super();
      }
      
      private static function _SafeStr_36() : void
      {
         var _loc1_:ByteArray = new _SafeStr_32() as ByteArray;
         var _loc2_:ByteArray = new _SafeStr_31() as ByteArray;
         var _loc3_:ByteArray = new _SafeStr_30() as ByteArray;
         _loc3_.endian = Endian.LITTLE_ENDIAN;
         _SafeStr_33 = _loc3_.readInt();
         var _loc4_:int = _loc2_.readByte();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _SafeStr_35(_loc2_);
            _loc5_++;
         }
         _loc4_ = _loc1_.readInt();
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _SafeStr_34(_loc1_,_SafeStr_27[_loc6_ % _SafeStr_27.length]);
            _loc6_++;
         }
         _SafeStr_28 = true;
      }
      
      private static function _SafeStr_34(param1:ByteArray, param2:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc4_:ByteArray = new ByteArray();
         param1.readBytes(_loc4_,0,_loc3_);
         var _loc5_:_SafeCls_22 = new _SafeCls_22(param2);
         _loc5_._SafeStr_39(_loc4_);
         _loc4_.position = 0;
         _SafeStr_29.push(_loc4_.readUTFBytes(_loc4_.length));
      }
      
      private static function _SafeStr_35(param1:ByteArray) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         param1.readBytes(_loc2_,0,16);
         _loc2_.position = 0;
         _SafeStr_27.push(_loc2_);
      }
      
      public static function _SafeStr_40(param1:int) : String
      {
         if(!_SafeStr_28)
         {
            _SafeStr_36();
         }
         return _SafeStr_29[param1 ^ _SafeStr_33];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_19 = "_a_-_---"
 * @identifier _SafeCls_20 = "_a_---"
 * @identifier _SafeCls_21 = "_a_-_-__"
 * @identifier _SafeCls_22 = "_a_-_-_"
 * @identifier _SafeCls_23 = "_a_-_"
 * @identifier _SafeStr_27 = "_a_----"
 * @identifier _SafeStr_28 = "_a_-___-"
 * @identifier _SafeStr_29 = "_a_-____"
 * @identifier _SafeStr_30 = "_a_-__"
 * @identifier _SafeStr_31 = "_a_--_"
 * @identifier _SafeStr_32 = "_a_--_-"
 * @identifier _SafeStr_33 = "_a_--"
 * @identifier _SafeStr_34 = "_a_--__"
 * @identifier _SafeStr_35 = "_a_-__-_"
 * @identifier _SafeStr_36 = "_a_-_--"
 * @identifier _SafeStr_39 = "_a_---_"
 * @identifier _SafeStr_40 = "_a_--_--"
 */
