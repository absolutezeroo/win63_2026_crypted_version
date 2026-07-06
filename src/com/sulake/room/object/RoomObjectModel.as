package com.sulake.room.object
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.utils.Dictionary;
   
   public class RoomObjectModel implements IRoomObjectModelController
   {
      
      private static const MAP_KEYS_PREFIX:String = "ROMC_MAP_KEYS_";
      
      private static const MAP_VALUES_PREFIX:String = "ROMC_MAP_VALUES_";
      
      private var _SafeStr_5487:Dictionary;
      
      private var _SafeStr_5536:Dictionary;
      
      private var _SafeStr_5524:Dictionary;
      
      private var _SafeStr_5649:Dictionary;
      
      private var _SafeStr_7136:Array;
      
      private var _SafeStr_6987:Array;
      
      private var _SafeStr_6943:Array;
      
      private var _SafeStr_7059:Array;
      
      private var _SafeStr_4584:int;
      
      public function RoomObjectModel()
      {
         super();
         _SafeStr_5487 = new Dictionary();
         _SafeStr_5536 = new Dictionary();
         _SafeStr_5524 = new Dictionary();
         _SafeStr_5649 = new Dictionary();
         _SafeStr_7136 = [];
         _SafeStr_6987 = [];
         _SafeStr_6943 = [];
         _SafeStr_7059 = [];
         _SafeStr_4584 = 0;
      }
      
      public function dispose() : void
      {
         var _loc1_:String = null;
         if(_SafeStr_5487 != null)
         {
            for(_loc1_ in _SafeStr_5487)
            {
               delete _SafeStr_5487[_loc1_];
            }
            _SafeStr_5487 = null;
         }
         if(_SafeStr_5536 != null)
         {
            for(_loc1_ in _SafeStr_5536)
            {
               delete _SafeStr_5536[_loc1_];
            }
            _SafeStr_5536 = null;
         }
         if(_SafeStr_5524 != null)
         {
            for(_loc1_ in _SafeStr_5524)
            {
               delete _SafeStr_5524[_loc1_];
            }
            _SafeStr_5524 = null;
         }
         if(_SafeStr_5649 != null)
         {
            for(_loc1_ in _SafeStr_5649)
            {
               delete _SafeStr_5649[_loc1_];
            }
            _SafeStr_5649 = null;
         }
         _SafeStr_6987 = [];
         _SafeStr_7136 = [];
         _SafeStr_7059 = [];
         _SafeStr_6943 = [];
      }
      
      public function hasNumber(param1:String) : Boolean
      {
         return _SafeStr_5487[param1] != null;
      }
      
      public function hasNumberArray(param1:String) : Boolean
      {
         return _SafeStr_5524[param1] != null;
      }
      
      public function hasString(param1:String) : Boolean
      {
         return _SafeStr_5536[param1] != null;
      }
      
      public function hasStringArray(param1:String) : Boolean
      {
         return _SafeStr_5649[param1] != null;
      }
      
      public function getNumber(param1:String) : Number
      {
         return _SafeStr_5487[param1];
      }
      
      public function getString(param1:String) : String
      {
         return _SafeStr_5536[param1];
      }
      
      public function getNumberArray(param1:String) : Array
      {
         var _loc2_:Array = _SafeStr_5524[param1];
         if(_loc2_ != null)
         {
            _loc2_ = _loc2_.slice();
         }
         return _loc2_;
      }
      
      public function getStringArray(param1:String) : Array
      {
         var _loc2_:Array = _SafeStr_5649[param1];
         if(_loc2_ != null)
         {
            _loc2_ = _loc2_.slice();
         }
         return _loc2_;
      }
      
      public function getStringToStringMap(param1:String) : _SafeCls_481
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         var _loc2_:Array = getStringArray("ROMC_MAP_KEYS_" + param1);
         var _loc3_:Array = getStringArray("ROMC_MAP_VALUES_" + param1);
         if(_loc2_ != null && _loc3_ != null && _loc2_.length == _loc3_.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_.add(_loc2_[_loc4_],_loc3_[_loc4_]);
               _loc4_++;
            }
         }
         return _loc5_;
      }
      
      public function setNumber(param1:String, param2:Number, param3:Boolean = false) : void
      {
         if(_SafeStr_7136.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_7136.push(param1);
         }
         if(_SafeStr_5487[param1] != param2)
         {
            _SafeStr_5487[param1] = param2;
            _SafeStr_4584 = _SafeStr_4584 + 1;
         }
      }
      
      public function setString(param1:String, param2:String, param3:Boolean = false) : void
      {
         if(_SafeStr_6987.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_6987.push(param1);
         }
         if(_SafeStr_5536[param1] != param2)
         {
            _SafeStr_5536[param1] = param2;
            _SafeStr_4584 = _SafeStr_4584 + 1;
         }
      }
      
      public function setNumberArray(param1:String, param2:Array, param3:Boolean = false) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(_SafeStr_6943.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_6943.push(param1);
         }
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            if(param2[_loc7_] is Number)
            {
               _loc6_.push(param2[_loc7_]);
            }
            _loc7_++;
         }
         var _loc5_:Array = _SafeStr_5524[param1];
         var _loc4_:Boolean = true;
         if(_loc5_ != null && _loc5_.length == _loc6_.length)
         {
            _loc7_ = _loc6_.length - 1;
            while(_loc7_ >= 0)
            {
               if(_loc6_[_loc7_] as Number != _loc5_[_loc7_] as Number)
               {
                  _loc4_ = false;
                  break;
               }
               _loc7_--;
            }
         }
         else
         {
            _loc4_ = false;
         }
         if(_loc4_)
         {
            return;
         }
         _SafeStr_5524[param1] = _loc6_;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function setStringArray(param1:String, param2:Array, param3:Boolean = false) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(_SafeStr_7059.indexOf(param1) >= 0)
         {
            return;
         }
         if(param3)
         {
            _SafeStr_7059.push(param1);
         }
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            if(param2[_loc7_] is String)
            {
               _loc6_.push(param2[_loc7_]);
            }
            _loc7_++;
         }
         var _loc5_:Array = _SafeStr_5649[param1];
         var _loc4_:Boolean = true;
         if(_loc5_ != null && _loc5_.length == _loc6_.length)
         {
            _loc7_ = _loc6_.length - 1;
            while(_loc7_ >= 0)
            {
               if(_loc6_[_loc7_] as String != _loc5_[_loc7_] as String)
               {
                  _loc4_ = false;
                  break;
               }
               _loc7_--;
            }
         }
         else
         {
            _loc4_ = false;
         }
         if(_loc4_)
         {
            return;
         }
         _SafeStr_5649[param1] = _loc6_;
         _SafeStr_4584 = _SafeStr_4584 + 1;
      }
      
      public function setStringToStringMap(param1:String, param2:_SafeCls_481, param3:Boolean = false) : void
      {
         if(param2 == null)
         {
            return;
         }
         setStringArray("ROMC_MAP_KEYS_" + param1,param2.getKeys(),param3);
         setStringArray("ROMC_MAP_VALUES_" + param1,param2.getValues(),param3);
      }
      
      public function getUpdateID() : int
      {
         return _SafeStr_4584;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4584 = "_-Lg"
 * @identifier _SafeStr_5487 = "_-t1E"
 * @identifier _SafeStr_5524 = "_-021"
 * @identifier _SafeStr_5536 = "_-sU"
 * @identifier _SafeStr_5649 = "_-4A"
 * @identifier _SafeStr_6943 = "_-M6"
 * @identifier _SafeStr_6987 = "_-S2Q"
 * @identifier _SafeStr_7059 = "_-GJ"
 * @identifier _SafeStr_7136 = "_-M2S"
 */
