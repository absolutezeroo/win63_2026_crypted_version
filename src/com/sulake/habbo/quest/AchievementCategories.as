package com.sulake.habbo.quest
{
   import _SafePkg_2411._SafeCls_3764;
   import flash.utils.Dictionary;
   
   public class AchievementCategories
   {
      
      private static const ACHIEVEMENT_DISABLED:int = 0;
      
      private static const ACHIEVEMENT_ENABLED:int = 1;
      
      private static const ACHIEVEMENT_ARCHIVED:int = 2;
      
      private static const ACHIEVEMENT_OFF_SEASON:int = 3;
      
      private static const ACHIEVEMENT_CONTROL_BY_WIRED:int = 4;
      
      public static const ACHIEVEMENT_CATEGORY_ARCHIVED:String = "archive";
      
      public static const ACHIEVEMENT_CATEGORY_NEW:String = "new";
      
      public static const ACHIEVEMENT_CATEGORY_WIRED_GAMES:String = "wired_games";
      
      private var _SafeStr_5776:Dictionary;
      
      private var _SafeStr_5555:Vector.<AchievementCategory>;
      
      private var _questEngine:HabboQuestEngine;
      
      public function AchievementCategories(param1:Array, param2:HabboQuestEngine)
      {
         var _loc7_:AchievementCategory = null;
         var _loc9_:AchievementCategory = null;
         var _loc5_:* = null;
         _SafeStr_5776 = new Dictionary();
         _SafeStr_5555 = new Vector.<AchievementCategory>(0);
         super();
         _questEngine = param2;
         var _loc3_:AchievementCategory = new AchievementCategory("archive");
         _SafeStr_5776["archive"] = _loc3_;
         var _loc4_:AchievementCategory = new AchievementCategory("wired_games");
         _SafeStr_5776["wired_games"] = _loc4_;
         var _loc6_:Vector.<_SafeCls_3764> = new Vector.<_SafeCls_3764>();
         var _loc8_:Vector.<String> = getNewAchievementCodes();
         for each(_loc5_ in param1)
         {
            if(_loc5_.category != "")
            {
               if(!(_loc5_.state == 4 && _loc5_.category != "wired_games"))
               {
                  if(_loc5_.state == 2)
                  {
                     _loc9_ = _SafeStr_5776["archive"];
                  }
                  else
                  {
                     _loc9_ = _SafeStr_5776[_loc5_.category];
                  }
                  if(_loc9_ == null)
                  {
                     _loc9_ = new AchievementCategory(_loc5_.category);
                     _SafeStr_5776[_loc5_.category] = _loc9_;
                     if(_loc5_.category != "misc")
                     {
                        _SafeStr_5555.push(_loc9_);
                     }
                     else
                     {
                        _loc7_ = _loc9_;
                     }
                  }
                  _loc9_.add(_loc5_);
                  if(achievementIsNew(_loc8_,_loc5_))
                  {
                     _loc6_.push(_loc5_);
                  }
               }
            }
         }
         if(_loc7_ != null)
         {
            _SafeStr_5555.push(_loc7_);
         }
         _SafeStr_5555.push(_loc3_);
         _SafeStr_5555.push(_loc4_);
         if(_loc6_.length > 0)
         {
            _loc9_ = new AchievementCategory("new");
            _SafeStr_5776["new"] = _loc9_;
            _SafeStr_5555.push(_loc9_);
            for each(_loc5_ in _loc6_)
            {
               _loc9_.add(_loc5_);
            }
         }
      }
      
      private function achievementIsNew(param1:Vector.<String>, param2:_SafeCls_3764) : Boolean
      {
         return param1.indexOf(param2.code) != -1;
      }
      
      private function getNewAchievementCodes() : Vector.<String>
      {
         var _loc2_:Vector.<String> = new Vector.<String>();
         var _loc3_:String = _questEngine.getProperty("achievements.new");
         var _loc1_:Array = _loc3_.split(",");
         for each(var _loc4_ in _loc1_)
         {
            _loc2_.push(_loc4_);
         }
         return _loc2_;
      }
      
      public function update(param1:_SafeCls_3764) : void
      {
         if(param1 == null || param1.category == "")
         {
            return;
         }
         var _loc2_:AchievementCategory = _SafeStr_5776[param1.category];
         if(_loc2_ != null)
         {
            _loc2_.update(param1);
         }
         _loc2_ = _SafeStr_5776["new"];
         if(_loc2_ != null)
         {
            _loc2_.update(param1);
         }
      }
      
      public function get categoryList() : Vector.<AchievementCategory>
      {
         return _SafeStr_5555;
      }
      
      public function getMaxProgress() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_5555)
         {
            _loc1_ += _loc2_.getMaxProgress();
         }
         return _loc1_;
      }
      
      public function getProgress() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_5555)
         {
            _loc1_ += _loc2_.getProgress();
         }
         return _loc1_;
      }
      
      public function getCategoryByCode(param1:String) : AchievementCategory
      {
         for each(var _loc2_ in _SafeStr_5555)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafeStr_5555 = "_-a2N"
 * @identifier _SafeStr_5776 = "_-eD"
 */
