package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_2008._SafeCls_3308;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.IViewCtrl;
   import com.sulake.habbo.navigator.UserCountRenderer;
   import com.sulake.habbo.navigator.Util;
   
   public class CategoryListCtrl implements IViewCtrl
   {
      
      private static const CATEGORY_SPACING:int = 5;
      
      private var _SafeStr_6217:UserCountRenderer;
      
      private var _navigator:HabboNavigator;
      
      private var _content:_SafeCls_1828;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _SafeStr_5350:IScrollbarWindow;
      
      public function CategoryListCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_6217 = new UserCountRenderer(_navigator);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6217)
         {
            _SafeStr_6217.dispose();
            _SafeStr_6217 = null;
         }
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc1_:_SafeCls_3308 = null;
         var _loc10_:_SafeCls_1828 = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Array = _navigator.data.allCategories;
         var _loc7_:_SafeCls_481 = _navigator.data.categoriesWithVisitorData.categoryToCurrentUserCountMap;
         var _loc8_:_SafeCls_481 = _navigator.data.categoriesWithVisitorData.categoryToMaxUserCountMap;
         var _loc9_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4652.getListItemAt(0));
         _loc4_ = 0;
         while(_loc4_ < _loc6_.length)
         {
            _loc1_ = _loc6_[_loc4_];
            if(_loc1_.visible)
            {
               _loc10_ = getCategoryContainer(_loc9_,_loc4_);
               if(_loc10_ == null)
               {
                  _loc10_ = createEntry(_loc4_);
                  _loc10_.id = _loc4_;
                  _loc9_.addChild(_loc10_);
               }
               _loc2_ = _loc7_.getValue(_loc1_.nodeId);
               _loc5_ = _loc8_.getValue(_loc1_.nodeId);
               refreshEntry(_loc10_,_loc1_,_loc2_,_loc5_);
               _loc10_.y = _loc3_;
               _loc3_ += _loc10_.height + 5;
               _loc10_.visible = true;
               _loc9_.height = Util.getLowestPoint(_loc9_) > 0 ? Util.getLowestPoint(_loc9_) + 5 : 0;
            }
            _loc4_++;
         }
         if(_SafeStr_5350 != null)
         {
            _SafeStr_5350.scrollV = 0;
            _SafeStr_5350.visible = true;
         }
      }
      
      public function refreshEntry(param1:_SafeCls_1828, param2:_SafeCls_3308, param3:int, param4:int) : void
      {
         param1.findChildByName("category_name_txt").caption = param2.visibleName;
         param1.findChildByName("arrow_right_icon").visible = true;
         _SafeStr_6217.refreshUserCount(param4,_SafeCls_1828(param1.findChildByName("enter_category_button")),param3,"${navigator.usercounttooltip.users}",297,35);
      }
      
      public function createEntry(param1:int) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_navigator.getXmlWindow("grs_category_selector"));
         setProcedureAndId(_loc2_,param1,"enter_category_button",onSelectCategory);
         _navigator.refreshButton(_loc2_,"navi_room_icon",true,null,0);
         return _loc2_;
      }
      
      private function onSelectCategory(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_3308 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _navigator.data.allCategories[param2.id];
            _navigator.mainViewCtrl.startSearch(2,1,"" + _loc3_.nodeId);
         }
      }
      
      private function getCategoryContainer(param1:_SafeCls_1828, param2:int) : _SafeCls_1828
      {
         return _SafeCls_1828(param1.getChildByID(param2));
      }
      
      private function setProcedureAndId(param1:_SafeCls_1828, param2:int, param3:String, param4:Function) : void
      {
         param1.findChildByName(param3).procedure = param4;
         param1.findChildByName(param3).id = param2;
      }
      
      public function set content(param1:_SafeCls_1828) : void
      {
         _content = param1;
         _SafeStr_4652 = _content ? IItemListWindow(_content.findChildByName("item_list_category")) : null;
         _SafeStr_5350 = _content ? IScrollbarWindow(_content.findChildByName("scroller")) : null;
      }
      
      public function get content() : _SafeCls_1828
      {
         return _content;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5350 = "_-e1g"
 * @identifier _SafeStr_6217 = "_-i1I"
 */
