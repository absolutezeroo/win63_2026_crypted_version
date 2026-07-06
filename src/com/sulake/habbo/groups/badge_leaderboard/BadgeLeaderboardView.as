package com.sulake.habbo.groups.badge_leaderboard
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class BadgeLeaderboardView implements _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4593:BadgeLeaderboardController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6060:BadgeLeaderboardEntryView;
      
      private var _SafeStr_6411:_SafeCls_1828;
      
      private var _SafeStr_5826:Vector.<BadgeLeaderboardEntryView>;
      
      private var _SafeStr_9453:int;
      
      public function BadgeLeaderboardView(param1:BadgeLeaderboardController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         createWindow();
         hide();
      }
      
      private function createWindow() : void
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc1_:XmlAsset = null;
         var _loc2_:int = 0;
         var _loc3_:BadgeLeaderboardEntryView = null;
         if(_window != null)
         {
            return;
         }
         _loc4_ = _SafeStr_4593.assets.getAssetByName("badge_leaderboard_view");
         _loc1_ = XmlAsset(_loc4_);
         _window = _windowManager.buildFromXML(XML(_loc1_.content),1) as _SafeCls_2110;
         _SafeStr_9453 = rankTypeExtendedImage.y;
         closeButton.procedure = onClose;
         dropdownRegion.procedure = onDropdownOpen;
         dropdownOpener.procedure = onDropdownOpen;
         hiddenDropdown.procedure = onDropdownSelection;
         previousButton.procedure = onPreviousPage;
         nextButton.procedure = onNextPage;
         _SafeStr_6411 = rankingList.getListItemByName("entry_template") as _SafeCls_1828;
         rankingList.removeListItem(_SafeStr_6411);
         _SafeStr_5826 = new Vector.<BadgeLeaderboardEntryView>();
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            _loc3_ = new BadgeLeaderboardEntryView(_SafeStr_6411.clone() as _SafeCls_1828);
            _loc3_.profileRegion.id = _loc2_;
            _loc3_.profileRegion.procedure = onProfileClicked;
            _loc3_.window.visible = false;
            rankingList.addListItem(_loc3_.window);
            _SafeStr_5826.push(_loc3_);
            _loc2_++;
         }
         _SafeStr_6060 = new BadgeLeaderboardEntryView(ownContainer,false,"rank_own");
         _SafeStr_6060.profileRegion.id = -1;
         _SafeStr_6060.profileRegion.procedure = onProfileClicked;
         ownContainer.visible = false;
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            hide();
         }
      }
      
      private function onDropdownOpen(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4593.onDropdownOpenClicked();
         }
      }
      
      private function onDropdownSelection(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_SELECTED")
         {
            _SafeStr_4593.onDropdownSelectionChanged(hiddenDropdown.selection);
         }
      }
      
      private function onPreviousPage(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4593.onPreviousPageClicked();
         }
      }
      
      private function onNextPage(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4593.onNextPageClicked();
         }
      }
      
      private function onProfileClicked(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4593.onProfileRegionClicked(param2.id);
         }
      }
      
      public function setDropdownOptions(param1:Array, param2:int) : void
      {
         hiddenDropdown.procedure = null;
         hiddenDropdown.populate(param1);
         hiddenDropdown.selection = param2;
         hiddenDropdown.procedure = onDropdownSelection;
      }
      
      public function setFrameStyle(param1:uint) : void
      {
         if(_window != null && _window.style != param1)
         {
            _window.style = param1;
         }
      }
      
      public function openDropdownMenu() : void
      {
         hiddenDropdown.openMenu();
         hiddenDropdown.activate();
      }
      
      public function setTitle(param1:String) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in titleTexts)
         {
            _loc2_.text = param1;
         }
      }
      
      public function setInfo(param1:String, param2:String) : void
      {
         rankTypeExtendedImage.assetUri = param1;
         rankTypeInfoText.text = param2;
      }
      
      public function setRankTypeExtendedImageYOffset(param1:int) : void
      {
         rankTypeExtendedImage.y = _SafeStr_9453 + param1;
      }
      
      public function setPagerEnabled(param1:Boolean, param2:Boolean) : void
      {
         if(param1)
         {
            previousButton.enable();
         }
         else
         {
            previousButton.disable();
         }
         if(param2)
         {
            nextButton.enable();
         }
         else
         {
            nextButton.disable();
         }
      }
      
      public function setEntryVisible(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _SafeStr_5826.length)
         {
            _SafeStr_5826[param1].window.visible = param2;
         }
      }
      
      public function setOwnEntryVisible(param1:Boolean) : void
      {
         ownContainer.visible = param1;
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(!isShowing())
         {
            return;
         }
         _loc1_ = _windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.removeChild(_window);
         }
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_window == null)
         {
            return;
         }
         if(isShowing())
         {
            _window.activate();
            return;
         }
         _loc1_ = _windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.addChild(_window);
            if(_window.parent == _loc1_)
            {
               _window.center();
            }
            _window.activate();
         }
      }
      
      public function isShowing() : Boolean
      {
         return _window != null && _window.parent != null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(_disposed)
         {
            return;
         }
         hide();
         if(_SafeStr_5826 != null)
         {
            for each(_loc1_ in _SafeStr_5826)
            {
               _loc1_.dispose();
            }
            _SafeStr_5826 = null;
         }
         if(_SafeStr_6411 != null)
         {
            _SafeStr_6411.dispose();
            _SafeStr_6411 = null;
         }
         if(_SafeStr_6060 != null)
         {
            _SafeStr_6060.dispose();
            _SafeStr_6060 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4593 = null;
         _windowManager = null;
         _disposed = true;
      }
      
      public function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByTag("close");
      }
      
      public function get frameTitleContainer() : _SafeCls_1828
      {
         return _window.findChildByName("hacky_title") as _SafeCls_1828;
      }
      
      public function get titleShadow0Text() : ITextWindow
      {
         return _window.findChildByName("title_txt_shadow_0") as ITextWindow;
      }
      
      public function get titleShadow1Text() : ITextWindow
      {
         return _window.findChildByName("title_txt_shadow_1") as ITextWindow;
      }
      
      public function get titleShadow2Text() : ITextWindow
      {
         return _window.findChildByName("title_txt_shadow_2") as ITextWindow;
      }
      
      public function get titleShadow3Text() : ITextWindow
      {
         return _window.findChildByName("title_txt_shadow_3") as ITextWindow;
      }
      
      public function get titleText() : ITextWindow
      {
         return _window.findChildByName("title_txt") as ITextWindow;
      }
      
      public function get titleTexts() : Vector.<ITextWindow>
      {
         return new <ITextWindow>[titleShadow0Text,titleShadow1Text,titleShadow2Text,titleShadow3Text,titleText];
      }
      
      public function get dropdownRegion() : IRegionWindow
      {
         return _window.findChildByName("dropdown_region") as IRegionWindow;
      }
      
      public function get dropdownOpener() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("dropdown_opener") as IStaticBitmapWrapperWindow;
      }
      
      public function get hiddenDropdown() : _SafeCls_2308
      {
         return _window.findChildByName("hidden_dropdown") as _SafeCls_2308;
      }
      
      public function get bodyContainer() : _SafeCls_1828
      {
         return _window.findChildByName("body") as _SafeCls_1828;
      }
      
      public function get infoContainer() : _SafeCls_1828
      {
         return _window.findChildByName("info_container") as _SafeCls_1828;
      }
      
      public function get rankTypeExtendedImage() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("rank_type_extended_img") as IStaticBitmapWrapperWindow;
      }
      
      public function get rankTypeInfoText() : ITextWindow
      {
         return _window.findChildByName("rank_type_info") as ITextWindow;
      }
      
      public function get rankingList() : IItemListWindow
      {
         return _window.findChildByName("ranking_list") as IItemListWindow;
      }
      
      public function get ownContainer() : _SafeCls_1828
      {
         return _window.findChildByName("own_container") as _SafeCls_1828;
      }
      
      public function get ownEntryView() : BadgeLeaderboardEntryView
      {
         return _SafeStr_6060;
      }
      
      public function get entryViews() : Vector.<BadgeLeaderboardEntryView>
      {
         return _SafeStr_5826;
      }
      
      public function get buttonsList() : IItemListWindow
      {
         return _window.findChildByName("buttons") as IItemListWindow;
      }
      
      public function get previousButton() : _SafeCls_2013
      {
         return _window.findChildByName("previous_btn") as _SafeCls_2013;
      }
      
      public function get nextButton() : _SafeCls_2013
      {
         return _window.findChildByName("next_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5826 = "_-yZ"
 * @identifier _SafeStr_6060 = "_-02W"
 * @identifier _SafeStr_6411 = "_-xC"
 * @identifier _SafeStr_9453 = "_-q5"
 */
