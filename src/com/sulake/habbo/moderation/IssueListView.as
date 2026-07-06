package com.sulake.habbo.moderation
{
   import _SafePkg_2231._SafeCls_3400;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   public class IssueListView
   {
      
      private var _SafeStr_6771:IssueManager;
      
      private var _SafeStr_6139:IssueBrowser;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_6621:_SafeCls_1828;
      
      private var _SafeStr_10737:BitmapData;
      
      private var _SafeStr_10802:BitmapData;
      
      private var _issueListLimit:int = 200;
      
      public function IssueListView(param1:IssueManager, param2:IssueBrowser, param3:IItemListWindow)
      {
         super();
         _SafeStr_6771 = param1;
         _SafeStr_6139 = param2;
         _SafeStr_4652 = param3;
         _SafeStr_6621 = param3.getListItemAt(0) as _SafeCls_1828;
         param3.removeListItems();
         _issueListLimit = param1.issueListLimit;
      }
      
      public function update(param1:Array) : void
      {
         var _loc9_:int = 0;
         var _loc2_:_SafeCls_1828 = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc14_:_SafeCls_1728 = null;
         var _loc12_:* = null;
         var _loc6_:_SafeCls_3400 = null;
         var _loc8_:_SafeCls_2133 = null;
         var _loc10_:String = null;
         var _loc11_:BitmapDataAsset = null;
         var _loc4_:BitmapData = null;
         if(_SafeStr_4652 == null)
         {
            return;
         }
         if(param1 == null || param1.length == 0)
         {
            _SafeStr_4652.destroyListItems();
            return;
         }
         param1.sortOn(["highestPriority","issueAgeInMilliseconds"],[16,16]);
         var _loc13_:int = _SafeStr_4652.numListItems;
         var _loc5_:int = int(param1.length);
         if(_loc5_ > _issueListLimit)
         {
            _loc5_ = _issueListLimit;
         }
         if(_loc13_ < _loc5_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc5_ - _loc13_)
            {
               _loc2_ = _SafeStr_6621.clone() as _SafeCls_1828;
               _SafeStr_4652.addListItem(_loc2_);
               _loc9_++;
            }
         }
         else if(_loc13_ > _loc5_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc13_ - _loc5_)
            {
               _loc3_ = _SafeStr_4652.removeListItemAt(0);
               _loc3_.dispose();
               _loc9_++;
            }
         }
         _loc9_ = 1;
         var _loc7_:int = getTimer();
         for each(_loc12_ in param1)
         {
            if(_loc9_ > _issueListLimit)
            {
               break;
            }
            if(_loc12_ == null || _SafeStr_6621 == null)
            {
               return;
            }
            _loc2_ = _SafeStr_4652.getListItemAt(_loc9_ - 1) as _SafeCls_1828;
            if(_loc2_ == null)
            {
               return;
            }
            _loc2_.width = _SafeStr_4652.width;
            _loc2_.color = _loc9_++ % 2 ? 4289914618 : 4294967295;
            _loc14_ = _loc2_.findChildByName("score");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.highestPriority.toString();
            }
            _loc6_ = _loc12_.getHighestPriorityIssue();
            if(_loc6_ == null)
            {
               return;
            }
            _loc14_ = _loc2_.findChildByName("source");
            if(_loc14_ != null)
            {
               _loc14_.caption = IssueCategoryNames.getSourceName(_loc6_.categoryId);
            }
            _loc14_ = _loc2_.findChildByName("category");
            if(_loc14_ != null)
            {
               _loc14_.caption = IssueCategoryNames.getCategoryName(_loc6_.reportedCategoryId);
            }
            _loc14_ = _loc2_.findChildByName("target_name");
            if(_loc14_ != null)
            {
               if(_loc6_.reportedUserId != 0)
               {
                  _loc14_.caption = _loc6_.reportedUserName;
               }
               else
               {
                  _loc14_.caption = "";
               }
            }
            _loc8_ = _loc2_.findChildByName("target_icon") as _SafeCls_2133;
            if(_loc8_ != null)
            {
               _loc10_ = _loc6_.reportedUserId ? "user_icon_png" : "room_icon_png";
               _loc11_ = _SafeStr_6139.assets.getAssetByName(_loc10_) as BitmapDataAsset;
               if(_loc11_ != null && _loc11_.content as BitmapData != null)
               {
                  _loc4_ = _loc11_.content as BitmapData;
                  if(_loc4_ != null)
                  {
                     _loc8_.bitmap = _loc4_.clone();
                  }
               }
            }
            _loc14_ = _loc2_.findChildByName("time");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.getOpenTime(_loc7_);
            }
            _loc14_ = _loc2_.findChildByName("msgs");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.getMessageCount().toString();
            }
            _loc14_ = _loc2_.findChildByName("picker");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.pickerName;
            }
            _loc14_ = _loc2_.findChildByName("pick_button");
            if(_loc14_ != null)
            {
               _loc14_.id = _loc12_.id;
               _loc14_.removeEventListener("WME_CLICK",onPick);
               _loc14_.addEventListener("WME_CLICK",onPick);
            }
            _loc14_ = _loc2_.findChildByName("handle_button");
            if(_loc14_ != null)
            {
               _loc14_.id = _loc12_.id;
               _loc14_.removeEventListener("WME_CLICK",onHandle);
               _loc14_.addEventListener("WME_CLICK",onHandle);
            }
            _loc14_ = _loc2_.findChildByName("release_button");
            if(_loc14_ != null)
            {
               _loc14_.id = _loc12_.id;
               _loc14_.removeEventListener("WME_CLICK",onRelease);
               _loc14_.addEventListener("WME_CLICK",onRelease);
            }
         }
      }
      
      private function onPick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6771 == null)
         {
            return;
         }
         _SafeStr_6771.pickBundle(param1.window.id,"pick button");
      }
      
      private function onHandle(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6139 == null)
         {
            return;
         }
         _SafeStr_6771.handleBundle(param1.window.id);
      }
      
      private function onRelease(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6771 == null)
         {
            return;
         }
         _SafeStr_6771.releaseBundle(param1.window.id);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_6139 = "_-h1h"
 * @identifier _SafeStr_6621 = "_-D26"
 * @identifier _SafeStr_6771 = "_-o1y"
 * @identifier _SafeStr_10737 = "_-51G"
 * @identifier _SafeStr_10802 = "_-pV"
 */
