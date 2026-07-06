package com.sulake.habbo.navigator.view
{
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import flash.utils.getTimer;
   
   public class LiftView implements _SafeCls_64
   {
      
      private static const AUTO_CYCLE_TIMEOUT_MS:uint = 8000;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_7415:_SafeCls_2254;
      
      private var _SafeStr_6982:IItemListWindow;
      
      private var _SafeStr_9143:IRegionWindow;
      
      private var _SafeStr_4874:int = -1;
      
      private var _SafeStr_6617:uint = getTimer();
      
      public function LiftView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         _navigator.registerUpdateReceiver(this,1000);
      }
      
      public function dispose() : void
      {
         _navigator.removeUpdateReceiver(this);
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function set pagerIconTemplate(param1:IRegionWindow) : void
      {
         _SafeStr_9143 = param1;
      }
      
      public function set borderWindow(param1:_SafeCls_2254) : void
      {
         _SafeStr_7415 = param1;
         _SafeStr_6982 = IItemListWindow(_SafeStr_7415.findChildByName("pager_itemlist"));
         IRegionWindow(_SafeStr_7415.findChildByName("room_image_click_region")).procedure = goToRoomRegionProcedure;
      }
      
      public function refresh(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         _SafeStr_6982.destroyListItems();
         _SafeStr_4874 = param1 ? 0 : _SafeStr_4874;
         _loc2_ = 0;
         while(_loc2_ < _navigator.liftDataContainer.liftedRooms.length)
         {
            _SafeStr_6982.addListItem(_SafeStr_9143.clone());
            _loc2_++;
         }
         setPagerToSelectedPage();
         drawSelectedPage();
      }
      
      private function setPagerToSelectedPage() : void
      {
         var _loc1_:int = 0;
         var _loc2_:IRegionWindow = null;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_6982.numListItems)
         {
            _loc2_ = IRegionWindow(_SafeStr_6982.getListItemAt(_loc1_));
            IStaticBitmapWrapperWindow(_loc2_.findChildByName("icon")).assetUri = _loc1_ == _SafeStr_4874 ? "progress_disk_flat_on" : "progress_disk_flat_off";
            _loc2_.id = _loc1_;
            _loc2_.procedure = pagerPageProcedure;
            _loc1_++;
         }
      }
      
      private function drawSelectedPage() : void
      {
         setPagerToSelectedPage();
         IStaticBitmapWrapperWindow(_SafeStr_7415.findChildByName("room_image")).assetUri = _navigator.liftDataContainer.getUrlForLiftImageAtIndex(_SafeStr_4874);
         if(_SafeStr_4874 < _navigator.liftDataContainer.liftedRooms.length)
         {
            _SafeStr_7415.findChildByName("caption_text").caption = _navigator.liftDataContainer.liftedRooms[_SafeStr_4874].caption;
         }
      }
      
      private function autoCycleToNextPage() : void
      {
         _SafeStr_4874 = _SafeStr_4874 + 1;
         if(_SafeStr_4874 > _navigator.liftDataContainer.liftedRooms.length - 1)
         {
            _SafeStr_4874 = 0;
         }
         refresh(false);
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:uint = uint(getTimer());
         if(_SafeStr_6617 + 8000 < _loc2_)
         {
            autoCycleToNextPage();
            _SafeStr_6617 = _loc2_;
         }
      }
      
      private function pagerPageProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(param2.id != _SafeStr_4874)
            {
               _SafeStr_4874 = param2.id;
               drawSelectedPage();
               _SafeStr_6617 = getTimer();
               _navigator.trackEventLog("browse.promotion","Promotion","",_SafeStr_4874);
            }
         }
      }
      
      private function goToRoomRegionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_navigator.liftDataContainer.liftedRooms.length > _SafeStr_4874)
            {
               _navigator.goToRoom(_navigator.liftDataContainer.liftedRooms[_SafeStr_4874].flatId,"promotion");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4874 = "_-71I"
 * @identifier _SafeStr_6617 = "_-D1"
 * @identifier _SafeStr_6982 = "_-v1A"
 * @identifier _SafeStr_7415 = "_-Sg"
 * @identifier _SafeStr_9143 = "_-8y"
 */
