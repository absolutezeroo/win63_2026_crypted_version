package com.sulake.habbo.campaign.calendar
{
   import _SafePkg_3317._SafeCls_3459;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.campaign.HabboCampaigns;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.display.BitmapData;
   import flash.display.Stage;
   import flash.events.Event;
   
   public class CalendarView implements _SafeCls_1739
   {
      
      private static const MARGIN:int = 75;
      
      private var _SafeStr_4593:HabboCampaigns;
      
      private var _SafeStr_4876:IModalDialog;
      
      private var _SafeStr_5221:int = -1;
      
      private var _itemsOnScreen:int;
      
      public function CalendarView(param1:HabboCampaigns, param2:_SafeCls_63)
      {
         var _loc7_:int = 0;
         var _loc5_:_SafeCls_1828 = null;
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4876 = param2.buildModalDialogFromXML(XML(_SafeStr_4593.assets.getAssetByName("campaign_calendar_xml").content));
         if(!_SafeStr_4876 || !_SafeStr_4876.rootWindow || !itemList)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = itemList.getListItemAt(0) as _SafeCls_1828;
         itemList.removeListItems();
         var _loc6_:int = calendarData.campaignDays;
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_ = CalendarItem.populateItem(_loc3_,calendarData,_loc7_);
            _loc5_.procedure = onInput;
            itemList.addListItem(_loc5_);
            _loc7_++;
         }
         var _loc4_:Stage = _SafeStr_4593.context.displayObjectContainer.stage;
         _loc4_.addEventListener("resize",onResize);
         window.procedure = onInput;
         onResize(null);
         setSelectedIndex(_SafeStr_4593.calendarData.currentDay);
      }
      
      public function dispose() : void
      {
         var _loc1_:Stage = null;
         if(_SafeStr_4876 != null)
         {
            _loc1_ = _SafeStr_4593.context.displayObjectContainer.stage;
            _loc1_.removeEventListener("resize",onResize);
            _SafeStr_4876.dispose();
            _SafeStr_4876 = null;
         }
      }
      
      public function setReceivedProduct(param1:_SafeCls_1908, param2:String = null) : void
      {
         setInfoText("${campaign.calendar.heading.product.received}",param1.name);
         updateThumbnail(param2);
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         updateThumbnail(param2);
      }
      
      private function updateThumbnail(param1:Object) : void
      {
         var _loc2_:_SafeCls_1828 = itemList.getListItemAt(_SafeStr_5221) as _SafeCls_1828;
         if(!_loc2_)
         {
            return;
         }
         CalendarItem.updateThumbnail(_loc2_,param1);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function hide() : void
      {
         _SafeStr_4593.hideCalendar();
      }
      
      private function onResize(param1:Event) : void
      {
         var _loc2_:Stage = _SafeStr_4593.context.displayObjectContainer.stage;
         _itemsOnScreen = Math.floor((_loc2_.stageWidth - 75 * 2) / (itemWidth + itemGap));
         _SafeStr_4876.rootWindow.width = calculateItemListWidth(_itemsOnScreen);
         var _loc3_:_SafeCls_1728 = window.findChildByName("btn_forward");
         if(_loc3_)
         {
            _loc3_.x = scrollerWidth - window.findChildByName("btn_back").x - _loc3_.width;
         }
         _loc3_ = window.findChildByName("calendar_scrollbar");
         if(_loc3_)
         {
            _loc3_.width = scrollerWidth;
         }
         window.center();
         if(_SafeStr_5221 > -1)
         {
            setSelectedIndex(_SafeStr_5221);
         }
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         switch(param2.name)
         {
            case "btn_present":
               _loc3_ = itemList.getListItemIndex(param1.target.parent);
               if(_loc3_ < 0)
               {
                  return;
               }
               if(_loc3_ != _SafeStr_5221)
               {
                  setSelectedIndex(_loc3_);
                  break;
               }
               _SafeStr_4593.openPackage(_SafeStr_5221);
               break;
            case "btn_back":
               setSelectedIndex(_SafeStr_5221 - 1);
               break;
            case "btn_forward":
               setSelectedIndex(_SafeStr_5221 + 1);
               break;
            case "btn_force_open":
               _SafeStr_4593.openPackageAsStaff(_SafeStr_5221);
               break;
            case "header_button_close":
               hide();
         }
      }
      
      private function setSelectedIndex(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc2_:_SafeCls_1828 = null;
         var _loc7_:_SafeCls_2013 = null;
         var _loc5_:String = null;
         var _loc4_:String = null;
         if(param1 < 0 || param1 >= calendarData.campaignDays)
         {
            return;
         }
         _SafeStr_5221 = param1;
         itemList.scrollH = calculateCenteredItemScrollH(_SafeStr_5221);
         _loc6_ = 0;
         while(_loc6_ < calendarData.campaignDays)
         {
            _loc2_ = itemList.getListItemAt(_loc6_) as _SafeCls_1828;
            CalendarItem.updateState(_loc2_,calendarData,_loc6_,param1);
            _loc6_++;
         }
         CalendarSpinnerUtil.createGradients(this,_SafeStr_5221);
         if(_SafeStr_4593.isAnyRoomController)
         {
            _loc7_ = window.findChildByName("btn_force_open") as _SafeCls_2013;
            _loc7_.visible = true;
         }
         var _loc3_:int = CalendarItem.resolveDayState(calendarData,param1);
         if(_SafeStr_5221 < 0)
         {
            setInfoText(null,null);
            if(_loc7_)
            {
               _loc7_.disable();
            }
         }
         else
         {
            switch(_loc3_ - 1)
            {
               case 0:
                  _loc5_ = "${campaign.calendar.info.unlocked}";
                  break;
               case 1:
                  _loc5_ = "${campaign.calendar.info.available.desktop}";
                  break;
               case 2:
                  _loc5_ = "${campaign.calendar.info.expired}";
                  break;
               case 3:
                  _loc5_ = "${campaign.calendar.info.future}";
            }
            _loc4_ = _SafeStr_4593.localizationManager.getLocalization("campaign.calendar.heading.day") || "";
            _loc4_ = _loc4_.replace("%number%",_SafeStr_5221 + 1);
            setInfoText(_loc4_,_loc5_);
            if(_loc7_)
            {
               if(_loc3_ != 1)
               {
                  _loc7_.enable();
               }
               else
               {
                  _loc7_.disable();
               }
            }
         }
      }
      
      private function setInfoText(param1:String, param2:String) : void
      {
         (window.findChildByName("info_heading") as ITextWindow).text = param1 || "";
         (window.findChildByName("info_body") as ITextWindow).text = param2 || "";
      }
      
      private function startItemWiggle(param1:int) : void
      {
      }
      
      public function get window() : _SafeCls_2110
      {
         return _SafeStr_4876 ? _SafeStr_4876.rootWindow as _SafeCls_2110 : null;
      }
      
      private function getItemIndexAt(param1:int) : int
      {
         return Math.floor((itemList.scrollH * itemList.maxScrollH + param1) / ((itemList.maxScrollH + scrollerWidth) / itemList.numListItems));
      }
      
      private function calculateCenteredItemScrollH(param1:int) : Number
      {
         return (calculateItemListWidth(param1) - (scrollerWidth - itemWidth) * 0.5) / itemList.maxScrollH;
      }
      
      public function calculateItemListWidth(param1:int) : Number
      {
         return param1 * itemWidth + Math.max(0,param1 - 1) * itemGap;
      }
      
      public function get itemList() : IItemListWindow
      {
         return window ? window.findChildByName("calendar_itemlist") as IItemListWindow : null;
      }
      
      public function get itemWidth() : int
      {
         return itemList && itemList.numListItems > 0 ? itemList.getListItemAt(0).width : 0;
      }
      
      public function get itemGap() : int
      {
         return itemList ? itemList.spacing : 0;
      }
      
      public function get scrollerWidth() : int
      {
         return window && window.content ? window.content.width : 0;
      }
      
      private function get calendarData() : _SafeCls_3459
      {
         return _SafeStr_4593.calendarData;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3459 = "_-9k"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4876 = "_-Py"
 * @identifier _SafeStr_5221 = "_-01I"
 */
