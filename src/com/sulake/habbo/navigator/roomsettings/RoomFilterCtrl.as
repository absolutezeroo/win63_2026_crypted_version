package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_2789._SafeCls_2890;
   import _SafePkg_2789._SafeCls_3522;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator._SafeCls_94;
   
   public class RoomFilterCtrl implements _SafeCls_47
   {
      
      private var _flatId:int;
      
      private var _navigator:_SafeCls_94;
      
      private var _SafeStr_4907:int = -1;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5075:Array;
      
      private var _SafeStr_5112:IItemListWindow;
      
      private var _SafeStr_5867:ITextFieldWindow;
      
      public function RoomFilterCtrl(param1:_SafeCls_94)
      {
         super();
         _navigator = param1;
         _SafeStr_5075 = [];
      }
      
      public function startRoomFilterEdit(param1:int) : void
      {
         _flatId = param1;
         _navigator.send(new _SafeCls_3522(_flatId));
         refreshWindow();
      }
      
      private function refreshWindow() : void
      {
         if(_navigator.data.enteredGuestRoom == null)
         {
            return;
         }
         prepareWindow();
         _window.visible = true;
         _window.invalidate();
         _window.activate();
         _navigator.tracking.trackEventLogOncePerSession("InterfaceExplorer","open","room.filter.seen");
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_navigator.getXmlWindow("iro_room_filter_framed"));
         _window.findChildByName("badword_remove_btn").addEventListener("WME_CLICK",onRemoveWordClick);
         _window.findChildByName("badword_add_btn").addEventListener("WME_CLICK",onAddWordClick);
         _window.findChildByTag("close").addEventListener("WME_CLICK",onCloseButtonClick);
         _SafeStr_5867 = _window.findChildByName("roomfilter_addword_txt") as ITextFieldWindow;
         _SafeStr_5112 = IItemListWindow(_window.findChildByName("badwords_itemlist"));
         refreshBadWords();
         _window.center();
      }
      
      public function onRoomFilterSettings(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(_SafeStr_5075.indexOf(param1[_loc2_]) == -1)
            {
               _SafeStr_5075.push(param1[_loc2_]);
            }
            _loc2_++;
         }
         if(_SafeStr_5112)
         {
            _SafeStr_5112.removeListItems();
            refreshBadWords();
         }
      }
      
      private function refreshBadWords() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1828 = null;
         _SafeStr_5112.autoArrangeItems = false;
         _loc2_ = 0;
         while(true)
         {
            _loc1_ = _SafeCls_1828(_SafeStr_5112.getListItemAt(_loc2_));
            if(_loc1_ == null)
            {
               if(_SafeStr_5075[_loc2_] == null)
               {
                  break;
               }
               _loc1_ = getListEntry(_loc2_);
               _SafeStr_5112.addListItem(_loc1_);
            }
            if(_SafeStr_5075[_loc2_] != null)
            {
               _loc1_.color = this.getBgColor(_loc2_,false);
               refreshEntryDetails(_loc1_,_SafeStr_5075[_loc2_]);
               _loc1_.visible = true;
               _loc1_.height = 20;
            }
            else
            {
               _loc1_.height = 0;
               _loc1_.visible = false;
            }
            _loc2_++;
         }
         _SafeStr_5112.autoArrangeItems = true;
         _SafeStr_5112.invalidate();
      }
      
      private function refreshEntryDetails(param1:_SafeCls_1828, param2:String) : void
      {
         param1.findChildByName("badword_txt").caption = param2;
      }
      
      private function onCloseButtonClick(param1:_SafeCls_1884) : void
      {
         disposeWindow();
      }
      
      private function onAddWordClick(param1:WindowMouseEvent) : void
      {
         addBadWord(_SafeStr_5867.text);
      }
      
      private function addBadWord(param1:String) : void
      {
         if(_SafeStr_5867 != null && _SafeStr_5867.text.length > 0)
         {
            _navigator.send(new _SafeCls_2890(_flatId,_SafeCls_2890._SafeStr_10333,param1));
            _navigator.send(new _SafeCls_3522(_flatId));
            _SafeStr_5867.text = "bobba";
         }
      }
      
      private function onRemoveWordClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4907 < 0)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_5112.getListItemAt(_SafeStr_4907));
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:String = _loc2_.findChildByName("badword_txt").caption;
         _loc2_.height = 0;
         _loc2_.visible = false;
         _loc2_ = null;
         if(_SafeStr_5075.indexOf(_loc3_) >= 0)
         {
            _SafeStr_5075.splice(_SafeStr_5075.indexOf(_loc3_),1);
         }
         _navigator.send(new _SafeCls_2890(_flatId,_SafeCls_2890._SafeStr_10373,_loc3_));
      }
      
      private function refreshColorsAfterClick(param1:IItemListWindow) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1828 = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5075.length)
         {
            _loc2_ = _SafeCls_1828(param1.getListItemAt(_loc3_));
            _loc2_.color = this.getBgColor(_loc3_,false);
            _loc3_++;
         }
      }
      
      private function getListEntry(param1:int) : _SafeCls_1828
      {
         if(!_navigator)
         {
            return null;
         }
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_navigator.getXmlWindow("ros_badword"));
         if(!_loc2_)
         {
            return null;
         }
         var _loc3_:IRegionWindow = IRegionWindow(_loc2_.findChildByName("bg_region"));
         _loc3_.addEventListener("WME_CLICK",onBgMouseClick);
         _loc3_.addEventListener("WME_OVER",onBgMouseOver);
         _loc3_.addEventListener("WME_OUT",onBgMouseOut);
         _loc2_.id = param1;
         return _loc2_;
      }
      
      protected function getBgColor(param1:int, param2:Boolean) : uint
      {
         if(param1 == _SafeStr_4907)
         {
            return 4288329945;
         }
         return param2 ? 4290173439 : (param1 % 2 != 0 ? 4294967295 : 4293519841);
      }
      
      private function onBgMouseClick(param1:_SafeCls_1884) : void
      {
         _SafeStr_4907 = param1.target.parent.id;
         refreshColorsAfterClick(param1.target.findParentByName("badwords_itemlist") as IItemListWindow);
      }
      
      private function onBgMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(param1.target.parent);
         _loc2_.color = getBgColor(-1,true);
      }
      
      private function onBgMouseOut(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(param1.target.parent);
         _loc2_.color = getBgColor(_loc2_.id,false);
      }
      
      public function close() : void
      {
         this._flatId = 0;
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      public function disposeWindow() : void
      {
         if(_window)
         {
            _window.visible = false;
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5112)
         {
            _SafeStr_5112.removeListItems();
            _SafeStr_5112.dispose();
            _SafeStr_5112 = null;
         }
         if(_SafeStr_5867)
         {
            _SafeStr_5867.dispose();
            _SafeStr_5867 = null;
         }
         if(_SafeStr_5075)
         {
            _SafeStr_5075.length = 0;
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         disposeWindow();
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2890 = "_-R2t"
 * @identifier _SafeCls_3522 = "_-w1j"
 * @identifier _SafePkg_2789 = "_-F1T"
 * @identifier _SafeStr_4907 = "_-Vl"
 * @identifier _SafeStr_5075 = "_-h1B"
 * @identifier _SafeStr_5112 = "_-Dg"
 * @identifier _SafeStr_5867 = "_-T2I"
 * @identifier _SafeStr_10333 = "_-wg"
 * @identifier _SafeStr_10373 = "_-m1e"
 */
