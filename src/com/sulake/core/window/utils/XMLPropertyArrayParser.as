package com.sulake.core.window.utils
{
   import com.sulake.core.utils._SafeCls_3252;
   import com.sulake.core.utils._SafeCls_481;
   
   public class XMLPropertyArrayParser extends _SafeCls_3252
   {
      
      public function XMLPropertyArrayParser()
      {
         super();
      }
      
      public static function parse(param1:XMLList) : Array
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_481 = new _SafeCls_481();
         var _loc3_:Array = [];
         var _loc2_:Array = [];
         _loc4_ = int(_SafeCls_3252.parseVariableList(param1,_loc6_,_loc3_));
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_.push(new PropertyStruct(_loc6_.getKey(_loc5_),_loc6_.getWithIndex(_loc5_),_loc3_[_loc5_],true));
            _loc5_++;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3252 = "_-L1o"
 */
