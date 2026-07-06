package com.sulake.habbo.quest
{
   import _SafePkg_2411._SafeCls_3764;
   
   public class AchievementCategory
   {
      
      private var _code:String;
      
      private var _SafeStr_6150:Vector.<_SafeCls_3764> = new Vector.<_SafeCls_3764>(0);
      
      public function AchievementCategory(param1:String)
      {
         super();
         _code = param1;
      }
      
      public function add(param1:_SafeCls_3764) : void
      {
         _SafeStr_6150.push(param1);
      }
      
      public function update(param1:_SafeCls_3764) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_3764 = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6150.length)
         {
            _loc2_ = _SafeStr_6150[_loc3_];
            if(_loc2_.achievementId == param1.achievementId)
            {
               _SafeStr_6150[_loc3_] = param1;
            }
            _loc3_++;
         }
      }
      
      public function getProgress() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_6150)
         {
            _loc1_ += _loc2_.finalLevel ? _loc2_.level : _loc2_.level - 1;
         }
         return _loc1_;
      }
      
      public function getMaxProgress() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_6150)
         {
            _loc1_ += _loc2_.levelCount;
         }
         return _loc1_;
      }
      
      public function get code() : String
      {
         return _code;
      }
      
      public function get achievements() : Vector.<_SafeCls_3764>
      {
         return _SafeStr_6150;
      }
      
      public function visibleInList() : Boolean
      {
         return _code != "new" && _code != "wired_games";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafeStr_6150 = "_-C1c"
 */
