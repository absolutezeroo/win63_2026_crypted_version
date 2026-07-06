package com.sulake.habbo.ui.widget.chatinput.habbiconselector
{
   import _SafePkg_2395._SafeCls_3701;
   import _SafePkg_1920._SafeCls_3291;
   import _SafePkg_1920._SafeCls_1919;
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.habbicons.HabbiconControllerEvent;
   import com.sulake.habbo.catalog.habbicons._SafeCls_1815;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.widget.chatinput.RoomChatInputView;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class HabbiconSelector
   {
      
      private static const SCREEN_LEFT_BORDER:int = 92;
      
      private static const CHAT_BAR_POPUP_OFFSET:int = 55;
      
      private static const MENU_MIN_HEIGHT:int = 91;
      
      private static const MENU_MAX_HEIGHT:int = 292;
      
      private static const TOP_BAR_HEIGHT:int = 42;
      
      private static const BOTTOM_PADDING:int = 6;
      
      private static const GRID_COLUMNS:int = 5;
      
      private static const SLOT_SIZE:int = 42;
      
      private static const SLOT_SPACING:int = 2;
      
      private static const SLOT_FILLED_COLOR:uint = 4280229663;
      
      private static const SLOT_EMPTY_COLOR:uint = 4281611316;
      
      private static const SLOT_FILLED_HOVER_COLOR:uint = 4280953386;
      
      private static const RECENT_LIMIT:int = 10;
      
      private static const SECTION_FAVORITES:String = "favorites";
      
      private static const _SafeStr_10952:String = "recent";
      
      private static const _SafeStr_10466:String = "collection";
      
      private static const SECTION_SEARCH:String = "search";
      
      private var _SafeStr_4695:RoomChatInputView;
      
      private var _SafeStr_4593:_SafeCls_1815;
      
      private var _window:_SafeCls_2254;
      
      private var _SafeStr_7781:_SafeCls_1828;
      
      private var _SafeStr_7161:_SafeCls_1728;
      
      private var _SafeStr_4831:IItemListWindow;
      
      private var _SafeStr_6261:_SafeCls_1828;
      
      private var _SafeStr_4880:ITextFieldWindow;
      
      private var _SafeStr_5810:ITextWindow;
      
      private var _SafeStr_5831:_SafeCls_1728;
      
      private var _SafeStr_6286:_SafeCls_1728;
      
      private var _emptyView:_SafeCls_1828;
      
      private var _SafeStr_4701:Array;
      
      private var _ownedSearchEntries:Array;
      
      private var _SafeStr_5688:Dictionary;
      
      private var _SafeStr_5260:Array;
      
      private var _SafeStr_6649:Dictionary;
      
      private var _SafeStr_7063:Dictionary;
      
      private var _SafeStr_5563:Boolean = true;
      
      private var _SafeStr_5172:Boolean = true;
      
      private var _SafeStr_6607:Boolean;
      
      private var _SafeStr_8104:String;
      
      public function HabbiconSelector(param1:RoomChatInputView, param2:_SafeCls_1728, param3:_SafeCls_1828)
      {
         var _loc4_:_SafeCls_76 = null;
         super();
         _SafeStr_4695 = param1;
         _SafeStr_4593 = param1.widget.roomUi ? param1.widget.roomUi.habbiconController : null;
         _SafeStr_7161 = param2;
         _SafeStr_7781 = param3;
         _SafeStr_4701 = [];
         _ownedSearchEntries = [];
         _SafeStr_5688 = new Dictionary();
         _SafeStr_5260 = [];
         _SafeStr_6649 = new Dictionary(true);
         _SafeStr_7063 = new Dictionary(true);
         _loc4_ = param1.widget.assets;
         _window = _SafeCls_2254(param1.widget.windowManager.buildFromXML(XML(_loc4_.getAssetByName("habbiconselector_menu_xml").content)));
         _window.visible = false;
         _SafeStr_7781.addChild(_window);
         _SafeStr_4831 = IItemListWindow(_window.findChildByName("habbicon_section_list"));
         _SafeStr_6261 = _SafeCls_1828(_SafeStr_4831.removeListItem(_SafeStr_4831.getListItemByName("habbicon_section_template")));
         _SafeStr_4880 = ITextFieldWindow(_window.findChildByName("habbicon_search_input"));
         _SafeStr_5810 = ITextWindow(_window.findChildByName("habbicon_search_placeholder"));
         _SafeStr_5831 = _window.findChildByName("habbicon_search_clear_button");
         _SafeStr_6286 = _window.findChildByName("habbicon_open_hub_button");
         _emptyView = _window.findChildByName("empty_view") as _SafeCls_1828;
         if(_SafeStr_4880)
         {
            _SafeStr_4880.addEventListener("WE_CHANGE",onSearchChanged);
            _SafeStr_4880.addEventListener("WKE_KEY_DOWN",onSearchKeyDown);
         }
         if(_SafeStr_5810)
         {
            _SafeStr_5810.addEventListener("WME_DOWN",onSearchPlaceholderDown);
         }
         if(_SafeStr_5831)
         {
            _SafeStr_5831.addEventListener("WME_CLICK",onSearchClearClicked);
         }
         if(_SafeStr_6286)
         {
            _SafeStr_6286.addEventListener("WME_CLICK",onOpenHubClicked);
         }
         if(_SafeStr_4593)
         {
            _SafeStr_4593.addEventListener("hce_owned_habbicons_updated",onControllerDataUpdated);
            _SafeStr_4593.addEventListener("hce_shop_data_updated",onControllerDataUpdated);
            _SafeStr_4593.addEventListener("hce_recent_habbicons_updated",onRecentHabbiconsUpdated);
         }
         setSearchState(false);
      }
      
      private static function isWindowInTree(param1:_SafeCls_1728, param2:_SafeCls_1728) : Boolean
      {
         while(param1 != null)
         {
            if(param1 == param2)
            {
               return true;
            }
            param1 = param1.parent;
         }
         return false;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4593)
         {
            _SafeStr_4593.removeEventListener("hce_owned_habbicons_updated",onControllerDataUpdated);
            _SafeStr_4593.removeEventListener("hce_shop_data_updated",onControllerDataUpdated);
            _SafeStr_4593.removeEventListener("hce_recent_habbicons_updated",onRecentHabbiconsUpdated);
            _SafeStr_4593 = null;
         }
         if(_SafeStr_4880)
         {
            _SafeStr_4880.removeEventListener("WE_CHANGE",onSearchChanged);
            _SafeStr_4880.removeEventListener("WKE_KEY_DOWN",onSearchKeyDown);
            _SafeStr_4880 = null;
         }
         if(_SafeStr_5810)
         {
            _SafeStr_5810.removeEventListener("WME_DOWN",onSearchPlaceholderDown);
            _SafeStr_5810 = null;
         }
         if(_SafeStr_5831)
         {
            _SafeStr_5831.removeEventListener("WME_CLICK",onSearchClearClicked);
            _SafeStr_5831 = null;
         }
         if(_SafeStr_6286)
         {
            _SafeStr_6286.removeEventListener("WME_CLICK",onOpenHubClicked);
            _SafeStr_6286 = null;
         }
         clearSections();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4831 = null;
         _SafeStr_6261 = null;
         _ownedSearchEntries = null;
         _SafeStr_5688 = null;
         _SafeStr_7161 = null;
         _SafeStr_7781 = null;
         _SafeStr_4695 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function get visible() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      public function toggle() : void
      {
         if(!_window)
         {
            return;
         }
         if(_window.visible)
         {
            hide();
            return;
         }
         _window.visible = true;
         if(_window.visible)
         {
            applyDeferredRecentSectionUpdate();
            renderIfDirty();
            alignToAnchor();
            focusSearch();
         }
      }
      
      public function hide(param1:Boolean = true) : void
      {
         if(_window && _window.visible)
         {
            _window.visible = false;
            if(param1 && _SafeStr_4593)
            {
               _SafeStr_4593.resetUnseenHabbicons();
               invalidateLayout();
            }
         }
      }
      
      public function containsWindow(param1:_SafeCls_1728) : Boolean
      {
         return isWindowInTree(param1,_window);
      }
      
      public function focusSearch() : void
      {
         if(_SafeStr_4880)
         {
            _SafeStr_4880.focus();
         }
      }
      
      public function alignToAnchor() : void
      {
         var _loc2_:Rectangle = null;
         var _loc1_:_SafeCls_1828 = null;
         var _loc3_:Point = null;
         if(!_window || !_window.visible || !_SafeStr_7161 || !_window.parent)
         {
            return;
         }
         _loc2_ = new Rectangle();
         _SafeStr_7161.getGlobalRectangle(_loc2_);
         _loc1_ = _SafeCls_1828(_window.parent);
         _loc1_.x = _loc2_.x;
         _loc1_.y = _loc2_.bottom - 55 - _window.height;
         _loc3_ = new Point();
         _loc1_.getGlobalPosition(_loc3_);
         if(_loc3_.x < 92)
         {
            _loc1_.x += 92 - _loc3_.x;
         }
         if(_loc1_.y < 0)
         {
            _loc1_.y = 0;
         }
      }
      
      private function onControllerDataUpdated(param1:Event) : void
      {
         invalidateSections();
         if(_window && _window.visible)
         {
            renderIfDirty();
            alignToAnchor();
         }
      }
      
      private function onRecentHabbiconsUpdated(param1:HabbiconControllerEvent) : void
      {
         var _loc2_:int = 0;
         if(!addRecentHabbicon(param1.habbiconId))
         {
            return;
         }
         if(_window && _window.visible)
         {
            _SafeStr_6607 = true;
            return;
         }
         if(_SafeStr_5563)
         {
            return;
         }
         _loc2_ = recentSectionIndex();
         if(!refreshRecentSectionState())
         {
            return;
         }
         if(!_window || !_window.visible || normalizedQuery().length > 0)
         {
            _SafeStr_5172 = true;
            return;
         }
         renderRecentSection(_loc2_);
         alignToAnchor();
      }
      
      private function applyDeferredRecentSectionUpdate() : void
      {
         if(!_SafeStr_6607)
         {
            return;
         }
         _SafeStr_6607 = false;
         if(_SafeStr_5563)
         {
            return;
         }
         if(refreshRecentSectionState())
         {
            _SafeStr_5172 = true;
         }
      }
      
      private function invalidateSections() : void
      {
         _SafeStr_5563 = true;
         _SafeStr_5172 = true;
      }
      
      private function invalidateLayout() : void
      {
         _SafeStr_5172 = true;
      }
      
      private function renderIfDirty() : void
      {
         var _loc1_:String = normalizedQuery();
         if(_SafeStr_8104 != _loc1_)
         {
            _SafeStr_5172 = true;
         }
         if(!_SafeStr_5563 && !_SafeStr_5172)
         {
            setSearchState(_loc1_.length > 0);
            return;
         }
         if(_SafeStr_5563)
         {
            refreshSections();
            _SafeStr_5563 = false;
         }
         refresh(_loc1_);
         _SafeStr_8104 = _loc1_;
         _SafeStr_5172 = false;
      }
      
      private function refreshSections() : void
      {
         var _loc4_:Array = null;
         var _loc3_:* = null;
         var _loc2_:HabbiconSelectorEntry = null;
         var _loc1_:Array = [];
         var _loc5_:Array = [];
         _SafeStr_4701 = [];
         _ownedSearchEntries = [];
         _SafeStr_5688 = new Dictionary();
         if(_SafeStr_4593 == null)
         {
            return;
         }
         syncRecentHabbiconIds();
         _loc4_ = _SafeStr_4593.ownedHabbicons;
         for each(_loc3_ in _loc4_)
         {
            _loc2_ = createEntry(_loc3_);
            if(_loc2_ != null)
            {
               _SafeStr_5688[_loc2_.habbiconId] = _loc2_;
               _ownedSearchEntries.push(_loc2_);
               if(_loc2_.favorite)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         sortEntries(_ownedSearchEntries);
         sortEntries(_loc1_);
         _loc5_ = buildRecentEntries();
         if(_loc1_.length > 0)
         {
            _SafeStr_4701.push(new HabbiconSelectorSection("favorites","favorites",localize("habbicons.favourites.title","Favorites"),_loc1_));
         }
         if(_loc5_.length > 0)
         {
            _SafeStr_4701.push(new HabbiconSelectorSection("recent","recent",localize("habbicon.recently.used","Recently used"),_loc5_));
         }
         addOwnedSetSections();
      }
      
      private function addOwnedSetSections() : void
      {
         var _loc3_:* = undefined;
         var _loc5_:* = null;
         var _loc2_:Array = null;
         var _loc4_:* = null;
         var _loc1_:HabbiconSelectorEntry = null;
         if(_SafeStr_4593 == null || !_SafeStr_4593.hasLoadedShopData)
         {
            return;
         }
         _loc3_ = _SafeStr_4593.shopCollections;
         for each(_loc5_ in _loc3_)
         {
            if(_loc5_ != null)
            {
               _loc2_ = [];
               if(_loc5_.habbicons != null)
               {
                  for each(_loc4_ in _loc5_.habbicons)
                  {
                     if(_loc4_ != null)
                     {
                        _loc1_ = _SafeStr_5688[_loc4_.habbiconId] as HabbiconSelectorEntry;
                        if(_loc1_ != null)
                        {
                           _loc2_.push(_loc1_);
                        }
                     }
                  }
               }
               if(_loc5_._SafeStr_5049 > 0)
               {
                  _loc1_ = _SafeStr_5688[_loc5_._SafeStr_5049] as HabbiconSelectorEntry;
                  if(_loc1_ != null)
                  {
                     _loc2_.push(_loc1_);
                  }
               }
               if(_loc2_.length > 0)
               {
                  _SafeStr_4701.push(new HabbiconSelectorSection("collection","collection:" + _loc5_.collectionId,resolveCollectionTitle(_loc5_),_loc2_));
               }
            }
         }
      }
      
      private function buildRecentEntries() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:HabbiconSelectorEntry = null;
         var _loc3_:Array = [];
         for each(_loc1_ in _SafeStr_5260)
         {
            _loc2_ = _SafeStr_5688[_loc1_] as HabbiconSelectorEntry;
            if(_loc2_ != null)
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      private function refreshRecentSectionState() : Boolean
      {
         var _loc2_:HabbiconSelectorSection = null;
         var _loc3_:Array = buildRecentEntries();
         var _loc1_:int = recentSectionIndex();
         if(_loc1_ >= 0)
         {
            _loc2_ = _SafeStr_4701[_loc1_] as HabbiconSelectorSection;
            if(sameEntries(_loc2_.entries,_loc3_))
            {
               return false;
            }
         }
         if(_loc3_.length == 0)
         {
            if(_loc1_ >= 0)
            {
               _SafeStr_4701.splice(_loc1_,1);
               return true;
            }
            return false;
         }
         if(_loc1_ >= 0)
         {
            _loc2_.entries = _loc3_;
            return true;
         }
         _SafeStr_4701.splice(recentInsertIndex(),0,new HabbiconSelectorSection("recent","recent",localize("habbicon.recently.used","Recently used"),_loc3_));
         return true;
      }
      
      private function renderRecentSection(param1:int) : void
      {
         var _loc4_:HabbiconSelectorSection = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:int = recentSectionIndex();
         var _loc5_:Number = Number(_SafeStr_4831.scrollV);
         if(param1 >= 0 && param1 < _SafeStr_4831.numListItems)
         {
            _loc3_ = _SafeStr_4831.removeListItemAt(param1);
            if(_loc3_ != null)
            {
               _loc3_.dispose();
            }
         }
         if(_loc2_ >= 0)
         {
            _loc4_ = _SafeStr_4701[_loc2_] as HabbiconSelectorSection;
            addSectionAt(_loc2_,_loc4_);
         }
         _emptyView.visible = _SafeStr_4701.length == 0;
         updateHeight();
         _SafeStr_4831.scrollV = _loc5_;
      }
      
      private function recentSectionIndex() : int
      {
         var _loc1_:int = 0;
         var _loc2_:HabbiconSelectorSection = null;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_4701.length)
         {
            _loc2_ = _SafeStr_4701[_loc1_] as HabbiconSelectorSection;
            if(_loc2_.type == "recent")
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return -1;
      }
      
      private function recentInsertIndex() : int
      {
         var _loc1_:HabbiconSelectorSection = _SafeStr_4701.length > 0 ? _SafeStr_4701[0] as HabbiconSelectorSection : null;
         return _loc1_ != null && _loc1_.type == "favorites" ? 1 : 0;
      }
      
      private function sameEntries(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         if(param1 == null || param2 == null || param1.length != param2.length)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_].habbiconId != param2[_loc3_].habbiconId)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      private function createEntry(param1:_SafeCls_1919) : HabbiconSelectorEntry
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         if(param1 == null)
         {
            return null;
         }
         _loc3_ = param1.habbiconState;
         if(_loc3_ != 2 && _loc3_ != 3)
         {
            return null;
         }
         _loc2_ = resolveEntryName(param1.habbiconId);
         return new HabbiconSelectorEntry(param1.habbiconId,_loc2_,seededColor(param1.habbiconId * 37),_loc3_ == 3);
      }
      
      private function resolveEntryName(param1:int) : String
      {
         var _loc2_:String = HabbiconAssetManager.getHabbiconNameKey(param1);
         return _loc2_ != null && _loc2_.length > 0 ? localize("habbicon_" + _loc2_ + "_name",_loc2_) : "Habbicon";
      }
      
      private function resolveCollectionTitle(param1:_SafeCls_3291) : String
      {
         if(param1 == null || param1.name == null || param1.name.length == 0)
         {
            return "Habbicons";
         }
         return localize("habbicon_collection_" + param1.name + "_name",param1.name);
      }
      
      private function localize(param1:String, param2:String) : String
      {
         var _loc3_:_SafeCls_85 = _SafeStr_4695 != null && _SafeStr_4695.widget != null ? _SafeStr_4695.widget.localizations : null;
         var _loc4_:String = _loc3_ != null ? _loc3_.getLocalization(param1,param2) : param2;
         return _loc4_ != null && _loc4_.length > 0 ? _loc4_ : param2;
      }
      
      private function sortEntries(param1:Array) : void
      {
         var entries:Array = param1;
         entries.sort(function(param1:HabbiconSelectorEntry, param2:HabbiconSelectorEntry):int
         {
            if(param1.favorite != param2.favorite)
            {
               return param1.favorite ? -1 : 1;
            }
            if(param1.name < param2.name)
            {
               return -1;
            }
            if(param1.name > param2.name)
            {
               return 1;
            }
            return param1.habbiconId - param2.habbiconId;
         });
      }
      
      private function refresh(param1:String = null) : void
      {
         var _loc4_:int = 0;
         var _loc5_:* = null;
         var _loc3_:Array = null;
         var _loc2_:* = null;
         clearSections();
         if(param1 == null)
         {
            param1 = normalizedQuery();
         }
         setSearchState(param1.length > 0);
         _loc4_ = 0;
         if(param1.length > 0)
         {
            _loc4_ = addSearchResultsSection(param1);
            _emptyView.visible = _loc4_ == 0;
            updateHeight();
            return;
         }
         for each(_loc5_ in _SafeStr_4701)
         {
            _loc3_ = [];
            for each(_loc2_ in _loc5_.entries)
            {
               if(param1.length == 0 || _loc2_.searchName.indexOf(param1) >= 0)
               {
                  _loc3_.push(_loc2_);
               }
            }
            if(_loc3_.length != 0)
            {
               addSection(new HabbiconSelectorSection(_loc5_.type,_loc5_.key,_loc5_.title,_loc3_));
               _loc4_++;
            }
         }
         _emptyView.visible = _loc4_ == 0;
         updateHeight();
      }
      
      private function addSearchResultsSection(param1:String) : int
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _ownedSearchEntries)
         {
            if(_loc2_.searchName.indexOf(param1) >= 0)
            {
               _loc3_.push(_loc2_);
            }
         }
         if(_loc3_.length == 0)
         {
            return 0;
         }
         addSection(new HabbiconSelectorSection("search","search",localize("habbicon.search.results","Search results"),_loc3_));
         return 1;
      }
      
      private function clearSections() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         if(!_SafeStr_4831)
         {
            return;
         }
         _SafeStr_6649 = new Dictionary(true);
         _SafeStr_7063 = new Dictionary(true);
         while(_SafeStr_4831.numListItems > 0)
         {
            _loc1_ = _SafeStr_4831.removeListItemAt(0);
            if(_loc1_)
            {
               _loc1_.dispose();
            }
         }
      }
      
      private function addSection(param1:HabbiconSelectorSection) : void
      {
         _SafeStr_4831.addListItem(createSectionWindow(param1));
      }
      
      private function addSectionAt(param1:int, param2:HabbiconSelectorSection) : void
      {
         _SafeStr_4831.addListItemAt(createSectionWindow(param2),param1);
      }
      
      private function createSectionWindow(param1:HabbiconSelectorSection) : _SafeCls_1828
      {
         var _loc6_:_SafeCls_1828 = null;
         var _loc12_:ITextWindow = null;
         var _loc15_:IItemGridWindow = null;
         var _loc2_:_SafeCls_1828 = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc14_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:HabbiconSelectorEntry = null;
         var _loc11_:IRegionWindow = null;
         var _loc5_:_SafeCls_2133 = null;
         var _loc3_:_SafeCls_2254 = null;
         var _loc13_:_SafeCls_1828 = null;
         var _loc9_:ITextWindow = null;
         _loc6_ = _SafeStr_6261.clone() as _SafeCls_1828;
         _loc6_.visible = true;
         _loc12_ = ITextWindow(_loc6_.findChildByName("section_title"));
         _loc12_.caption = param1.title;
         _loc15_ = IItemGridWindow(_loc6_.findChildByName("habbicon_grid"));
         _loc2_ = _loc15_.getGridItemAt(0) as _SafeCls_1828;
         _loc15_.removeGridItems();
         _loc4_ = int(param1.entries.length);
         _loc8_ = Math.max(1,Math.ceil(_loc4_ / 5));
         _loc14_ = _loc8_ * 5;
         _loc7_ = 0;
         while(_loc7_ < _loc14_)
         {
            _loc10_ = _loc7_ < _loc4_ ? param1.entries[_loc7_] : null;
            _loc11_ = _loc2_.clone() as IRegionWindow;
            _loc11_.toolTipCaption = _loc10_ ? _loc10_.name : "";
            addWheelListeners(_loc11_);
            _loc5_ = _SafeCls_2133(_loc11_.findChildByName("habbicon_icon"));
            if(_loc5_)
            {
               addWheelListeners(_loc5_);
               if(_loc5_.bitmap)
               {
                  _loc5_.bitmap.dispose();
                  _loc5_.bitmap = null;
               }
               if(_loc10_)
               {
                  _loc5_.bitmap = createHabbiconBitmap(_loc10_.habbiconId,_loc10_.color);
                  _loc5_.visible = true;
                  _loc5_.invalidate();
               }
               else
               {
                  _loc5_.visible = false;
               }
            }
            if(_loc10_)
            {
               _loc11_.addEventListener("WME_CLICK",onHabbiconClicked);
               _loc11_.addEventListener("WME_OVER",onHabbiconHovered);
               _loc11_.addEventListener("WME_OUT",onHabbiconOut);
            }
            _loc11_.mouseThreshold = _loc10_ ? 0 : 10;
            _loc3_ = _SafeCls_2254(_loc11_.findChildByName("habbicon_item_bg"));
            if(_loc3_)
            {
               addWheelListeners(_loc3_);
               _loc3_.color = _loc10_ ? 4280229663 : 4281611316;
            }
            if(_loc10_ && isUnseen(_loc10_.habbiconId))
            {
               _loc13_ = _SafeStr_4695.widget.windowManager.createUnseenItemCounter();
               _loc9_ = _loc13_.findChildByName("count") as ITextWindow;
               if(_loc9_)
               {
                  _loc9_.caption = "1";
               }
               _loc13_.x = _loc11_.width - _loc13_.width - 1;
               _loc13_.y = 1;
               _loc11_.addChild(_loc13_);
            }
            _loc15_.addGridItem(_loc11_);
            _SafeStr_7063[_loc11_] = true;
            if(_loc10_)
            {
               _SafeStr_6649[_loc11_] = _loc10_;
            }
            _loc7_++;
         }
         _loc15_.height = _loc8_ * 42 + (_loc8_ - 1) * 2;
         _loc6_.height = 20 + _loc15_.height + 2;
         _loc2_.dispose();
         return _loc6_;
      }
      
      private function updateHeight() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!_window || !_SafeStr_4831)
         {
            return;
         }
         _loc3_ = int(_SafeStr_4831.scrollableRegion.height);
         _loc1_ = Math.max(46,_loc3_ + 2);
         _loc2_ = 292 - 42 - 6;
         _loc1_ = Math.min(_loc1_,_loc2_);
         _SafeStr_4831.height = _loc1_;
         _window.height = Math.max(91,42 + _loc1_ + 6);
         _window.invalidate();
      }
      
      private function normalizedQuery() : String
      {
         var _loc1_:String = null;
         if(!_SafeStr_4880)
         {
            return "";
         }
         _loc1_ = _SafeStr_4880.text;
         if(!_loc1_)
         {
            return "";
         }
         return _loc1_.toLowerCase();
      }
      
      private function onSearchPlaceholderDown(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4880)
         {
            _SafeStr_4880.focus();
         }
      }
      
      private function onSearchChanged(param1:_SafeCls_1884) : void
      {
         invalidateLayout();
         renderIfDirty();
         alignToAnchor();
      }
      
      private function onSearchKeyDown(param1:WindowKeyboardEvent) : void
      {
         if(param1.keyCode != 27 || _SafeStr_4880.text.length == 0)
         {
            return;
         }
         clearSearch();
      }
      
      private function onSearchClearClicked(param1:WindowMouseEvent) : void
      {
         clearSearch();
      }
      
      private function clearSearch() : void
      {
         if(_SafeStr_4880)
         {
            _SafeStr_4880.text = "";
         }
         invalidateLayout();
         renderIfDirty();
         alignToAnchor();
      }
      
      private function onOpenHubClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4695.openHabbiconHub();
         hide();
      }
      
      private function onHabbiconClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:HabbiconSelectorEntry = resolveEntry(param1.window);
         if(!_loc2_)
         {
            return;
         }
         if(_SafeStr_4593)
         {
            _SafeStr_4593.removeUnseenHabbicon(_loc2_.habbiconId);
            _SafeStr_4593.noteHabbiconUsed(_loc2_.habbiconId);
         }
         else if(addRecentHabbicon(_loc2_.habbiconId))
         {
            _SafeStr_6607 = true;
         }
         sendTriggerHabbicon(_loc2_.habbiconId);
         if(!param1.shiftKey)
         {
            hide(false);
         }
      }
      
      private function sendTriggerHabbicon(param1:int) : void
      {
         _SafeStr_4695.widget.handler.container.connection.send(new _SafeCls_3701(param1));
      }
      
      private function isUnseen(param1:int) : Boolean
      {
         return _SafeStr_4593 != null && _SafeStr_4593.isUnseenHabbicon(param1);
      }
      
      private function syncRecentHabbiconIds() : void
      {
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         if(_SafeStr_4593 == null)
         {
            return;
         }
         _loc2_ = _SafeStr_4593.recentHabbiconIds;
         _SafeStr_5260 = [];
         for each(_loc1_ in _loc2_)
         {
            _SafeStr_5260.push(_loc1_);
         }
      }
      
      private function addRecentHabbicon(param1:int) : Boolean
      {
         var _loc2_:int = _SafeStr_5260.indexOf(param1);
         if(param1 <= 0 || _loc2_ == 0)
         {
            return false;
         }
         if(_loc2_ >= 0)
         {
            _SafeStr_5260.splice(_loc2_,1);
         }
         _SafeStr_5260.unshift(param1);
         if(_SafeStr_5260.length > 10)
         {
            _SafeStr_5260.length = 10;
         }
         return true;
      }
      
      private function addWheelListeners(param1:_SafeCls_1728) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("WME_WHEEL",onSelectorWheel);
         param1.addEventListener("WME_WHEEL_HORIZONTAL",onSelectorWheel);
      }
      
      private function onSelectorWheel(param1:WindowMouseEvent) : void
      {
         var _loc2_:Number = NaN;
         if(!_SafeStr_4831)
         {
            return;
         }
         _loc2_ = Number(param1.type == "WME_WHEEL_HORIZONTAL" ? -param1.delta : param1.delta);
         if(_SafeStr_4831.scrollWithWheel(_loc2_,param1.type == "WME_WHEEL_HORIZONTAL" || param1.shiftKey))
         {
            param1.stopPropagation();
         }
      }
      
      private function onHabbiconHovered(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_2254 = null;
         var _loc2_:_SafeCls_1828 = resolveHabbiconWindow(param1.window);
         if(!_loc2_)
         {
            return;
         }
         _loc3_ = _SafeCls_2254(_loc2_.findChildByName("habbicon_item_bg"));
         if(_loc3_)
         {
            _loc3_.color = 4280953386;
         }
      }
      
      private function onHabbiconOut(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_2254 = null;
         var _loc2_:_SafeCls_1828 = resolveHabbiconWindow(param1.window);
         if(!_loc2_)
         {
            return;
         }
         _loc3_ = _SafeCls_2254(_loc2_.findChildByName("habbicon_item_bg"));
         if(_loc3_)
         {
            _loc3_.color = _SafeStr_6649[_loc2_] ? 4280229663 : 4281611316;
         }
      }
      
      private function resolveEntry(param1:_SafeCls_1728) : HabbiconSelectorEntry
      {
         var _loc2_:_SafeCls_1828 = resolveHabbiconWindow(param1);
         return _loc2_ ? _SafeStr_6649[_loc2_] as HabbiconSelectorEntry : null;
      }
      
      private function resolveHabbiconWindow(param1:_SafeCls_1728) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1728 = param1;
         while(_loc2_ != null)
         {
            if(_loc2_ is _SafeCls_1828 && _SafeStr_7063[_loc2_] != null)
            {
               return _SafeCls_1828(_loc2_);
            }
            _loc2_ = _loc2_.parent;
         }
         return null;
      }
      
      private function setSearchState(param1:Boolean) : void
      {
         if(_SafeStr_5810)
         {
            _SafeStr_5810.visible = !param1;
         }
         if(_SafeStr_5831)
         {
            _SafeStr_5831.visible = param1;
         }
      }
      
      private function seededColor(param1:int) : uint
      {
         var _loc2_:int = param1 % 6;
         switch(_loc2_)
         {
            case 0:
               return 16371247;
            case 1:
               return 15964719;
            case 2:
               return 15695663;
            case 3:
               return 9358143;
            case 4:
               return 5095656;
            default:
               return 12813557;
         }
      }
      
      private function createHabbiconBitmap(param1:int, param2:uint) : BitmapData
      {
         var _loc3_:BitmapData = HabbiconAssetManager.getPreviewBitmap(param1,false);
         if(_loc3_ != null)
         {
            return _loc3_.clone();
         }
         return new BitmapData(40,40,false,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1815 = "_-P1V"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1919 = "_-I1q"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafeCls_3701 = "_-N1j"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_2395 = "_-R1L"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4695 = "_-Ba"
 * @identifier _SafeStr_4701 = "_-zE"
 * @identifier _SafeStr_4831 = "_-E1I"
 * @identifier _SafeStr_4880 = "_-4b"
 * @identifier _SafeStr_5049 = "_-Ev"
 * @identifier _SafeStr_5172 = "_-vM"
 * @identifier _SafeStr_5260 = "_-84"
 * @identifier _SafeStr_5563 = "_-S1s"
 * @identifier _SafeStr_5688 = "_-91y"
 * @identifier _SafeStr_5810 = "_-a1D"
 * @identifier _SafeStr_5831 = "_-vA"
 * @identifier _SafeStr_6261 = "_-Z2j"
 * @identifier _SafeStr_6286 = "_-3D"
 * @identifier _SafeStr_6607 = "_-82e"
 * @identifier _SafeStr_6649 = "_-if"
 * @identifier _SafeStr_7063 = "_-nX"
 * @identifier _SafeStr_7161 = "_-X2G"
 * @identifier _SafeStr_7781 = "_-9Z"
 * @identifier _SafeStr_8104 = "_-pT"
 * @identifier _SafeStr_10466 = "_-O1U"
 * @identifier _SafeStr_10952 = "_-3f"
 */
