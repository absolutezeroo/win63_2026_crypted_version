package _SafePkg_2538
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_481;
   
   public class WiredObjectInspectionData
   {
      
      private static var _SafeStr_10219:int = 0;
      
      private static var _SafeStr_10354:int = 1;
      
      private static var _SafeStr_11235:int = -10;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_8298:int;
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8727:_SafeCls_481;
      
      private var _SafeStr_8650:Vector.<int> = null;
      
      public function WiredObjectInspectionData(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         super();
         _SafeStr_4778 = param1.readInteger();
         if(_SafeStr_4778 == _SafeStr_10219)
         {
            _SafeStr_4841 = param1.readInteger();
         }
         else if(_SafeStr_4778 == _SafeStr_10354)
         {
            _SafeStr_8298 = param1.readInteger();
         }
         _SafeStr_8727 = new _SafeCls_481();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readString();
            _loc6_ = param1.readInteger();
            _SafeStr_8727.add(_loc5_,_loc6_);
            _loc4_ += 1;
         }
         if(_SafeStr_4778 == _SafeStr_10219)
         {
            _loc3_ = param1.readInteger();
            _SafeStr_8650 = new Vector.<int>();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = param1.readInteger();
               _SafeStr_8650.push(_loc2_);
               _loc4_ += 1;
            }
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get userIndex() : int
      {
         return _SafeStr_8298;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get variableValues() : _SafeCls_481
      {
         return _SafeStr_8727;
      }
      
      public function get configuredInWireds() : Vector.<int>
      {
         return _SafeStr_8650;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_8298 = "_-l1W"
 * @identifier _SafeStr_8650 = "_-X11"
 * @identifier _SafeStr_8727 = "_-61U"
 * @identifier _SafeStr_10219 = "_-O8"
 * @identifier _SafeStr_10354 = "_-gF"
 * @identifier _SafeStr_11235 = "_-f1A"
 */
