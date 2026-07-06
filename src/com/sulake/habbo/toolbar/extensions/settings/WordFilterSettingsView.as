package com.sulake.habbo.toolbar.extensions.settings
{
   import _SafePkg_4205.GetCustomFilterResultMessageEventParser;
   import _SafePkg_4205.ModifyCustomFilterResultMessageEventParser;
   import _SafePkg_3580._SafeCls_3579;
   import _SafePkg_3580._SafeCls_3793;
   import _SafePkg_2413._SafeCls_2763;
   import _SafePkg_2413._SafeCls_2412;
   import _SafePkg_2413._SafeCls_2506;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.toolbar.HabboToolbar;
   
   public class WordFilterSettingsView implements _SafeCls_47
   {
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_4907:int = -1;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5075:Array;
      
      private var _SafeStr_5112:IItemListWindow;
      
      private var _SafeStr_5867:ITextFieldWindow;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function WordFilterSettingsView(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         _SafeStr_5075 = [];
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_3793(onModifyCustomFilter));
         addMessageEvent(new _SafeCls_3579(onCustomWords));
         prepareWindow();
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         var _loc1_:XmlAsset = _toolbar.assets.getAssetByName("custom_word_filter_settings_xml") as XmlAsset;
         _window = _toolbar.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
         _window.findChildByName("remove_btn").addEventListener("WME_CLICK",onRemoveWordClick);
         _window.findChildByName("add_btn").addEventListener("WME_CLICK",onAddWordClick);
         _window.findChildByName("back_btn").addEventListener("WME_CLICK",onCloseButtonClick);
         _SafeStr_5867 = _window.findChildByName("add_word_input") as ITextFieldWindow;
         _SafeStr_5112 = IItemListWindow(_window.findChildByName("wordlist"));
         _toolbar.connection.send(new _SafeCls_2412());
      }
      
      private function onModifyCustomFilter(param1:_SafeCls_3793) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ModifyCustomFilterResultMessageEventParser = param1.getParser();
         if(_loc2_.result == 1)
         {
            if(_SafeStr_5075.indexOf(_loc2_.word) == -1)
            {
               _SafeStr_5075.push(_loc2_.word);
            }
         }
         else if(_loc2_.result == 3)
         {
            _loc3_ = _SafeStr_5075.indexOf(_loc2_.word);
            if(_loc3_ != -1)
            {
               _SafeStr_5075.splice(_loc3_,1);
            }
         }
         refreshBadWords();
      }
      
      private function onCustomWords(param1:_SafeCls_3579) : void
      {
         var _loc3_:int = 0;
         var _loc2_:GetCustomFilterResultMessageEventParser = param1.getParser();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.words.length)
         {
            if(_SafeStr_5075.indexOf(_loc2_.words[_loc3_]) == -1)
            {
               _SafeStr_5075.push(_loc2_.words[_loc3_]);
            }
            _loc3_++;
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
         param1.findChildByName("text").caption = param2;
      }
      
      private function onCloseButtonClick(param1:_SafeCls_1884) : void
      {
         disposeWindow();
      }
      
      private function onAddWordClick(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_5867)
         {
            return;
         }
         var _loc2_:String = _SafeStr_5867.text;
         if(_loc2_ && _loc2_.length > 0 && _SafeStr_5075.indexOf(_loc2_) == -1)
         {
            _toolbar.connection.send(new _SafeCls_2763(_loc2_));
            _SafeStr_5867.text = "";
            _SafeStr_4907 = -1;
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
         var _loc3_:String = _loc2_.findChildByName("text").caption;
         _SafeStr_4907 = -1;
         _toolbar.connection.send(new _SafeCls_2506(_loc3_));
      }
      
      private function refreshColorsAfterClick(param1:IItemListWindow) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1828 = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5075.length)
         {
            _loc2_ = _SafeCls_1828(param1.getListItemAt(_loc3_));
            _loc2_.color = getBgColor(_loc3_,false);
            _loc3_++;
         }
      }
      
      private function getListEntry(param1:int) : _SafeCls_1828
      {
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("custom_word_filter_item_xml") as XmlAsset;
         var _loc2_:_SafeCls_1828 = _toolbar.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_1828;
         if(!_loc2_)
         {
            return null;
         }
         var _loc4_:IRegionWindow = IRegionWindow(_loc2_.findChildByName("bg_region"));
         _loc4_.addEventListener("WME_CLICK",onBgMouseClick);
         _loc4_.addEventListener("WME_OVER",onBgMouseOver);
         _loc4_.addEventListener("WME_OUT",onBgMouseOut);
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
         refreshColorsAfterClick(param1.target.findParentByName("wordlist") as IItemListWindow);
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
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_toolbar.communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      private function removeMessageEvents() : void
      {
         if(!_toolbar.communicationManager || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function disposeWindow() : void
      {
         removeMessageEvents();
         if(_window)
         {
            _window.findChildByName("remove_btn").removeEventListener("WME_CLICK",onRemoveWordClick);
            _window.findChildByName("add_btn").removeEventListener("WME_CLICK",onAddWordClick);
            _window.findChildByName("back_btn").removeEventListener("WME_CLICK",onCloseButtonClick);
            _window.visible = false;
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5112)
         {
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
         _toolbar = null;
      }
      
      public function get disposed() : Boolean
      {
         return _toolbar == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2412 = "_-W26"
 * @identifier _SafeCls_2506 = "_-rq"
 * @identifier _SafeCls_2763 = "_-D1R"
 * @identifier _SafeCls_3579 = "_-L1u"
 * @identifier _SafeCls_3793 = "_-O2s"
 * @identifier _SafePkg_2413 = "_-y1E"
 * @identifier _SafePkg_3580 = "_-f11"
 * @identifier _SafePkg_4205 = "_-02q"
 * @identifier _SafeStr_4907 = "_-Vl"
 * @identifier _SafeStr_5075 = "_-h1B"
 * @identifier _SafeStr_5112 = "_-Dg"
 * @identifier _SafeStr_5867 = "_-T2I"
 */
