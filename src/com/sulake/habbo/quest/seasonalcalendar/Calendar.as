package com.sulake.habbo.quest.seasonalcalendar
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.utils.Timer;
   
   public class Calendar implements _SafeCls_47, _SafeCls_64
   {
      
      private static const BG_IMAGE_PREFIX:String = "background_";
      
      private static const ENTITY_IMAGE_PREFIX:String = "day";
      
      private static const ENTITY_IMAGE_UNCOMPLETE_POSTFIX:String = "_uncomplete";
      
      private static const ENTITY_IMAGE_COMPLETED_POSTFIX:String = "_completed";
      
      private static const SHOW_FUTURE_INACTIVE_ENTITIES_COUNT:int = 2;
      
      private static const _SafeStr_11743:int = 3;
      
      private static const ENTITY_SPACING:int = 80;
      
      private static const ENTITIES_LEFT_MARGIN:int = 37;
      
      private static const _SafeStr_10641:int = 7;
      
      private static const DAILY_REFRESH_DELAY_MINUTES:int = 5;
      
      private static const FLASH_PULSE_LENGHT_IN_MS:int = 2000;
      
      private static const FLASH_MAX_BRIGHTNESS:int = 100;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_4565:MainWindow;
      
      private var _SafeStr_5897:Array;
      
      private var _backgroundImageCache:Vector.<BitmapData>;
      
      private var _graphicEntityCache:Vector.<BitmapData>;
      
      private var _SafeStr_7107:_SafeCls_481;
      
      private var _bgAssetNameArray:Array;
      
      private var _SafeStr_8868:String;
      
      private var _SafeStr_5038:_SafeCls_4471;
      
      private var _entityWindows:Vector.<_SafeCls_1828>;
      
      private var _states:Array;
      
      private var _SafeStr_6102:CalendarArrowButton;
      
      private var _SafeStr_5894:CalendarArrowButton;
      
      private var _SafeStr_4875:_SafeCls_1828;
      
      private var _SafeStr_8430:_SafeCls_1828;
      
      private var _SafeStr_5529:_SafeCls_2133;
      
      private var _SafeStr_4614:int = -1;
      
      private var _SafeStr_5166:int = -1;
      
      private var _highestAvailableQuestIndex:int = -1;
      
      private var _maximumEntities:int = 42;
      
      private var _SafeStr_4903:Timer;
      
      private var _SafeStr_5896:int = 0;
      
      private var _SafeStr_8491:int = 0;
      
      private var _SafeStr_7029:int = 0;
      
      private var _SafeStr_5686:int = -1;
      
      private var _SafeStr_7134:int;
      
      private var _SafeStr_7948:int = -1;
      
      private var _SafeStr_8217:Boolean = false;
      
      private var _SafeStr_8275:Boolean = false;
      
      private var _SafeStr_6250:Timer;
      
      private var _SafeStr_6717:int = -1;
      
      public function Calendar(param1:HabboQuestEngine, param2:MainWindow)
      {
         super();
         _questEngine = param1;
         _SafeStr_4565 = param2;
      }
      
      private static function adjustBrightness(param1:uint, param2:int) : uint
      {
         var _loc3_:int = Math.min(255,Math.max(0,(param1 >> 16 & 0xFF) + param2));
         var _loc5_:int = Math.min(255,Math.max(0,(param1 >> 8 & 0xFF) + param2));
         var _loc4_:int = Math.min(255,Math.max(0,(param1 & 0xFF) + param2));
         return ((_loc3_ & 0xFF) << 16) + ((_loc5_ & 0xFF) << 8) + (_loc4_ & 0xFF);
      }
      
      private function getImageGalleryHost() : String
      {
         return _SafeStr_8868;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            _questEngine.removeUpdateReceiver(this);
            cleanUpEntityWindows();
            if(_SafeStr_5038 != null)
            {
               _SafeStr_5038.dispose();
               _SafeStr_5038 = null;
            }
            if(_SafeStr_6102 != null)
            {
               _SafeStr_6102.dispose();
               _SafeStr_6102 = null;
            }
            if(_SafeStr_5894 != null)
            {
               _SafeStr_5894.dispose();
               _SafeStr_5894 = null;
            }
            if(_SafeStr_4903 != null)
            {
               _SafeStr_4903.stop();
               _SafeStr_4903 = null;
            }
            if(_SafeStr_6250 != null)
            {
               _SafeStr_6250.stop();
               _SafeStr_6250 = null;
            }
            _backgroundImageCache = null;
            _graphicEntityCache = null;
            _states = null;
            _SafeStr_7107 = null;
            _bgAssetNameArray = null;
            _questEngine = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onQuests(param1:Array) : void
      {
         var _loc4_:Date = new Date();
         _SafeStr_6717 = _loc4_.getDate();
         var _loc2_:int = _SafeStr_5166;
         _SafeStr_5897 = [];
         _highestAvailableQuestIndex = 0;
         var _loc3_:_SafeCls_1975 = null;
         for each(_loc3_ in param1)
         {
            if(_questEngine.isSeasonalQuest(_loc3_))
            {
               _SafeStr_5897.push(_loc3_);
               if(_highestAvailableQuestIndex < _loc3_.sortOrder - 1)
               {
                  _highestAvailableQuestIndex = _loc3_.sortOrder - 1;
               }
            }
         }
         _SafeStr_5897.sortOn(["sortOrder"]);
         _maximumEntities = int(_questEngine.configuration.getProperty("seasonalQuestCalendar.maximum.entities"));
         _SafeStr_5166 = Math.min(_maximumEntities,_highestAvailableQuestIndex + 1 + 2);
         if(_loc2_ != -1 && _SafeStr_5166 > _loc2_)
         {
            prepareImages();
         }
      }
      
      public function prepare(param1:_SafeCls_2110) : void
      {
         var _loc2_:_SafeCls_2133 = null;
         _SafeStr_8868 = _SafeStr_4565.getCalendarImageGalleryHost();
         _SafeStr_4875 = _SafeCls_1828(param1.findChildByName("calendar_cont"));
         _SafeStr_5529 = _SafeCls_2133(param1.findChildByName("background_slice"));
         _SafeStr_8430 = _SafeCls_1828(param1.findChildByName("entity_template"));
         _SafeStr_8430.visible = false;
         _SafeStr_5038 = new _SafeCls_4471();
         _SafeStr_6102 = new CalendarArrowButton(_questEngine.assets,_SafeCls_2133(param1.findChildByName("button_left")),0,scrollArrowProcedure);
         _SafeStr_5894 = new CalendarArrowButton(_questEngine.assets,_SafeCls_2133(param1.findChildByName("button_right")),1,scrollArrowProcedure);
         _loc2_ = _SafeCls_2133(param1.findChildByName("stripe_mask_left"));
         _loc2_.bitmap = BitmapData(_SafeCls_1742(_questEngine.assets.getAssetByName("stripe_mask_L")).content);
         _loc2_ = _SafeCls_2133(param1.findChildByName("stripe_mask_right"));
         _loc2_.bitmap = BitmapData(_SafeCls_1742(_questEngine.assets.getAssetByName("stripe_mask_R")).content);
         if(_SafeStr_4614 == -1)
         {
            goToDay(_SafeStr_4565.currentDay);
         }
         prepareImages();
         var _loc3_:Date = new Date();
         _SafeStr_6717 = _loc3_.getDate();
         _SafeStr_6250 = new Timer(60000 * 5);
         _SafeStr_6250.addEventListener("timer",onDateRefreshTimer);
         _SafeStr_6250.start();
         onDateRefreshTimer(new TimerEvent("timer"));
         _questEngine.registerUpdateReceiver(this,1);
         _SafeStr_4903 = new Timer(10,10);
      }
      
      public function close() : void
      {
         cleanUpEntityWindows();
         if(_SafeStr_5038 != null)
         {
            _SafeStr_5038.initializeImageChain(new Vector.<BitmapData>());
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(var _loc3_ in _SafeStr_5897)
         {
            _loc1_ = _loc3_.sortOrder - 1;
            _loc2_ = int(_loc3_.completedCampaign ? 2 : _states[_loc1_]);
            if(_loc2_ != _states[_loc1_])
            {
               retrieveEntityImageAsset(_loc3_.sortOrder,_loc2_);
               updateEntityIndicatorPanel(_loc1_,false);
               if(_loc2_ == 2 && _SafeStr_5686 == _loc1_)
               {
                  stopFlashing();
               }
            }
         }
         initializeBackgroundRendererIfAllImagesInCache();
         initializeEntitiesIfAllImagesInCache();
      }
      
      public function goToDay(param1:int) : void
      {
         scrollToIndex(Math.max(0,Math.min(param1 - 3,maxScrollRightIndex)));
      }
      
      private function prepareImages() : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = Math.ceil(_SafeStr_5166 / 7) + 1;
         _bgAssetNameArray = new Array(_loc1_);
         _backgroundImageCache = new Vector.<BitmapData>(_loc1_);
         _graphicEntityCache = new Vector.<BitmapData>(_SafeStr_5166);
         _states = new Array(_SafeStr_5166);
         var _loc8_:Vector.<BitmapData> = new Vector.<BitmapData>();
         _loc6_ = 0;
         while(_loc6_ < _loc1_)
         {
            _loc8_.push(new BitmapData(640,320,false,16777215));
            _loc6_++;
         }
         _SafeStr_5038.initializeImageChain(_loc8_);
         _loc4_ = firstBgIndex;
         while(_loc4_ <= lastBgIndex)
         {
            retrieveBackgroundImageAsset(_loc4_);
            _loc4_++;
         }
         _SafeStr_7107 = new _SafeCls_481();
         for each(var _loc9_ in _SafeStr_5897)
         {
            if(_loc9_.sortOrder <= _maximumEntities)
            {
               _loc7_ = _loc9_.completedCampaign ? 2 : 0;
               _loc2_ = _loc9_.sortOrder - 1 >= firstVisibleIndex && _loc9_.sortOrder - 1 <= lastVisibleIndex;
               retrieveEntityImageAsset(_loc9_.sortOrder,_loc7_,!_loc2_);
            }
         }
         if(_SafeStr_5897.length < _SafeStr_5166)
         {
            _loc3_ = _highestAvailableQuestIndex + 1;
            while(_loc3_ < _SafeStr_5166)
            {
               retrieveEntityImageAsset(_loc3_ + 1,1,_loc3_ > lastVisibleIndex);
               _loc3_++;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_5166)
         {
            if(_states[_loc5_] == null)
            {
               retrieveEntityImageAsset(_loc5_ + 1,3,_loc5_ < firstVisibleIndex || _loc5_ > lastVisibleIndex);
            }
            _loc5_++;
         }
      }
      
      private function initializeBackgroundRendererIfAllImagesInCache() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
         if(!areViewableBackgroundBitmapsInitialized())
         {
            return;
         }
         var _loc4_:Array = [];
         var _loc5_:Vector.<BitmapData> = new Vector.<BitmapData>();
         _loc2_ = 0;
         while(_loc2_ < _backgroundImageCache.length)
         {
            _loc1_ = _backgroundImageCache[_loc2_];
            if(_loc1_ != null)
            {
               _loc5_.push(_loc1_);
            }
            else
            {
               _loc5_.push(new BitmapData(640,320,false,16777215));
               _loc4_.push(_loc2_);
            }
            _loc2_++;
         }
         _SafeStr_5038.initializeImageChain(_loc5_);
         assignCurrentBackgroundSlice();
         for each(var _loc3_ in _loc4_)
         {
            retrieveBackgroundImageAsset(_loc3_);
         }
      }
      
      private function cleanUpEntityWindows() : void
      {
         if(_entityWindows == null)
         {
            return;
         }
         for each(var _loc1_ in _entityWindows)
         {
            _SafeStr_4875.removeChild(_loc1_);
            _loc1_.dispose();
         }
         _entityWindows = null;
      }
      
      private function initializeEntitiesIfAllImagesInCache() : void
      {
         var _loc8_:_SafeCls_1828 = null;
         var _loc6_:int = 0;
         var _loc9_:_SafeCls_2133 = null;
         var _loc2_:_SafeCls_1728 = null;
         var _loc1_:_SafeCls_1728 = null;
         var _loc3_:_SafeCls_1728 = null;
         if(!areViewableEntityBitmapsInitialized())
         {
            return;
         }
         cleanUpEntityWindows();
         if(_entityWindows == null)
         {
            _entityWindows = new Vector.<_SafeCls_1828>();
         }
         var _loc5_:Array = [];
         for each(var _loc4_ in _graphicEntityCache)
         {
            _loc8_ = _SafeCls_1828(_SafeStr_8430.clone());
            _loc6_ = int(_entityWindows.length);
            if(_loc4_ != null)
            {
               _loc9_ = _loc8_.findChildByName("entity_bitmap") as _SafeCls_2133;
               _loc9_.width = _loc4_.width;
               _loc9_.height = _loc4_.height;
               _loc9_.bitmap = _loc4_.clone();
            }
            else
            {
               _loc5_.push(_loc6_);
            }
            _loc2_ = _loc8_.findChildByName("entity_mouse_region");
            _loc2_.procedure = entityMouseRegionWindowProcedure;
            if(_states[_loc6_] == 1 || _states[_loc6_] == 2 || _states[_loc6_] == 3)
            {
               _loc2_.visible = false;
            }
            _loc8_.visible = true;
            _SafeStr_4875.addChild(_loc8_);
            _entityWindows.push(_loc8_);
            updateEntityIndicatorPanel(_loc6_,false);
         }
         repositionEntityWrappers();
         updateEntityVisibilities();
         _loc1_ = _SafeStr_4875.findChildByName("stripe_mask_left");
         _SafeStr_4875.setChildIndex(_loc1_,_SafeStr_4875.numChildren - 1);
         _loc1_ = _SafeStr_4875.findChildByName("stripe_mask_right");
         _SafeStr_4875.setChildIndex(_loc1_,_SafeStr_4875.numChildren - 1);
         _loc3_ = _SafeStr_4875.findChildByName("button_left");
         _SafeStr_4875.setChildIndex(_loc3_,_SafeStr_4875.numChildren - 1);
         _loc3_ = _SafeStr_4875.findChildByName("button_right");
         _SafeStr_4875.setChildIndex(_loc3_,_SafeStr_4875.numChildren - 1);
         for each(var _loc7_ in _loc5_)
         {
            retrieveEntityImageAsset(_loc7_ + 1,_states[_loc7_]);
         }
         if(_states[_SafeStr_4565.currentDay - 1] == 0)
         {
            startFlashingAtIndex(_SafeStr_4565.currentDay - 1);
         }
      }
      
      private function get firstVisibleIndex() : int
      {
         var _loc1_:int = _SafeStr_4614 - 1;
         return _loc1_ < 0 ? 0 : _loc1_;
      }
      
      private function get lastVisibleIndex() : int
      {
         var _loc2_:int = _SafeStr_4614 + 7 + 1;
         var _loc1_:int = _SafeStr_5166 - 1;
         return _loc2_ > _loc1_ ? _loc1_ : _loc2_;
      }
      
      private function areViewableEntityBitmapsInitialized() : Boolean
      {
         var _loc1_:int = 0;
         if(_graphicEntityCache == null)
         {
            return false;
         }
         _loc1_ = firstVisibleIndex;
         while(_loc1_ <= lastVisibleIndex)
         {
            if(_graphicEntityCache[_loc1_] == null)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      private function get firstBgIndex() : int
      {
         var _loc2_:int = getBackgroundSliceOffset(_SafeStr_4614);
         var _loc1_:int = _SafeStr_5038.getImageIndexForOffset(_loc2_);
         return _loc1_ < 0 ? 0 : _loc1_;
      }
      
      private function get lastBgIndex() : int
      {
         var _loc1_:int = getBackgroundSliceOffset(_SafeStr_4614);
         return _SafeStr_5038.getImageIndexForOffset(_loc1_ + 640);
      }
      
      private function areViewableBackgroundBitmapsInitialized() : Boolean
      {
         var _loc1_:int = 0;
         if(_backgroundImageCache == null)
         {
            return false;
         }
         var _loc2_:int = getBackgroundSliceOffset(_SafeStr_4614);
         _loc1_ = firstBgIndex;
         while(_loc1_ <= lastBgIndex)
         {
            if(_backgroundImageCache[_loc1_] == null)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      private function updateEntityIndicatorPanel(param1:int, param2:Boolean) : void
      {
         var _loc6_:BitmapData = null;
         var _loc7_:String = null;
         if(_entityWindows == null || _entityWindows.length < param1 - 1)
         {
            return;
         }
         var _loc3_:_SafeCls_2254 = _SafeCls_2254(_entityWindows[param1].findChildByName("entity_indicator"));
         var _loc5_:uint = uint(CalendarEntityStateEnums.INDICATOR_COLOR[_states[param1]]);
         if(param2)
         {
            _loc5_ += 2105376;
         }
         if(_SafeStr_5686 != param1)
         {
            _loc3_.color = _loc5_;
         }
         var _loc9_:_SafeCls_2133 = _SafeCls_2133(_entityWindows[param1].findChildByName("entity_indicator_status"));
         if(_states[param1] == 2)
         {
            _loc6_ = BitmapData(_questEngine.assets.getAssetByName("calendar_quest_complete").content);
            _loc9_.width = _loc6_.width;
            _loc9_.height = _loc6_.height;
            _loc9_.bitmap = _loc6_.clone();
         }
         else
         {
            _loc9_.bitmap = null;
         }
         var _loc4_:ITextWindow = _loc3_.findChildByName("entity_indicator_text") as ITextWindow;
         var _loc8_:_SafeCls_1975 = getQuestByEntityWindowIndex(param1);
         if(_loc8_ != null)
         {
            _loc4_.text = _questEngine.getCampaignName(_loc8_);
         }
         else
         {
            _loc7_ = _SafeCls_1975.getCampaignLocalizationKeyForCode(_questEngine.getSeasonalCampaignCodePrefix() + "_" + (param1 + 1));
            _loc4_.text = _questEngine.getCampaignNameByCode(_loc7_);
         }
      }
      
      private function retrieveEntityImageAsset(param1:int, param2:int, param3:Boolean = false) : void
      {
         var _loc4_:String = "day" + param1;
         switch(param2)
         {
            case 0:
            case 1:
            case 3:
               _loc4_ += "_uncomplete";
               break;
            case 2:
               _loc4_ += "_completed";
         }
         _states[param1 - 1] = param2;
         _SafeStr_7107[_loc4_] = param1 - 1;
         var _loc5_:_SafeCls_1742 = _questEngine.assets.getAssetByName(_loc4_);
         if(_loc5_ != null)
         {
            assignEntityBitmapToCacheByAssetName(_loc4_);
            initializeEntitiesIfAllImagesInCache();
         }
         else if(!param3)
         {
            loadAssetFromImageGallery(_loc4_,onEntityImageAssetDownloaded);
         }
      }
      
      private function retrieveBackgroundImageAsset(param1:int) : void
      {
         var _loc2_:String = "background_" + (param1 + 1);
         _bgAssetNameArray[param1] = _loc2_;
         var _loc3_:_SafeCls_1742 = _questEngine.assets.getAssetByName(_loc2_);
         if(_loc3_ != null)
         {
            assignBackgroundBitmapToCacheByAssetName(_loc2_);
            initializeBackgroundRendererIfAllImagesInCache();
         }
         else
         {
            loadAssetFromImageGallery(_loc2_,onBackgroundImageAssetDownloaded);
         }
      }
      
      private function loadAssetFromImageGallery(param1:String, param2:Function) : void
      {
         var _loc5_:String = getImageGalleryHost() + param1 + ".png";
         var _loc3_:URLRequest = new URLRequest(_loc5_);
         var _loc4_:AssetLoaderStruct = _questEngine.assets.loadAssetFromFile(param1,_loc3_,"image/png");
         if(_loc4_ && !_loc4_.disposed)
         {
            _loc4_.addEventListener("AssetLoaderEventComplete",param2);
            _loc4_.addEventListener("AssetLoaderEventError",param2);
         }
      }
      
      private function onBackgroundImageAssetDownloaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            assignBackgroundBitmapToCacheByAssetName(_loc2_.assetName);
         }
         initializeBackgroundRendererIfAllImagesInCache();
      }
      
      private function onEntityImageAssetDownloaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            assignEntityBitmapToCacheByAssetName(_loc2_.assetName);
         }
         initializeEntitiesIfAllImagesInCache();
      }
      
      private function assignBackgroundBitmapToCacheByAssetName(param1:String) : void
      {
         var _loc2_:int = _bgAssetNameArray.indexOf(param1);
         if(_loc2_ == -1)
         {
            return;
         }
         var _loc3_:_SafeCls_1742 = _questEngine.assets.getAssetByName(param1);
         _backgroundImageCache[_loc2_] = _loc3_ != null ? _loc3_.content as BitmapData : new BitmapData(640,320);
      }
      
      private function assignEntityBitmapToCacheByAssetName(param1:String) : void
      {
         var _loc3_:_SafeCls_1742 = _questEngine.assets.getAssetByName(param1);
         var _loc2_:int = int(_SafeStr_7107[param1]);
         if(_loc2_ == -1 || _loc2_ >= _graphicEntityCache.length)
         {
            return;
         }
         _graphicEntityCache[_loc2_] = _loc3_ != null ? _loc3_.content as BitmapData : new BitmapData(1,1,true,0);
      }
      
      private function repositionEntityWrappers() : void
      {
         var _loc1_:int = 0;
         if(_entityWindows == null)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < _entityWindows.length)
         {
            _entityWindows[_loc1_].x = (_loc1_ - _SafeStr_4614) * 80 + _SafeStr_5896 + 37;
            _loc1_++;
         }
      }
      
      private function getBackgroundSliceOffset(param1:int) : int
      {
         return param1 * 80;
      }
      
      private function assignCurrentBackgroundSlice() : void
      {
         var _loc1_:BitmapData = _SafeStr_5038.getSlice(getBackgroundSliceOffset(_SafeStr_4614),_SafeStr_4875.width);
         _SafeStr_5529.x = 0;
         _SafeStr_5529.width = _loc1_.width;
         _SafeStr_5529.height = _loc1_.height;
         _SafeStr_5529.bitmap = _loc1_.clone();
      }
      
      private function assignScrollableBackgroundSlice(param1:int) : void
      {
         var _loc3_:BitmapData = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         if(param1 < _SafeStr_4614)
         {
            _loc5_ = _SafeStr_4614 - param1;
            _loc4_ = getBackgroundSliceOffset(param1);
            _loc3_ = _SafeStr_5038.getSlice(_loc4_,_SafeStr_4875.width + 80 * _loc5_);
            _SafeStr_7029 = -(80 * _loc5_);
         }
         else
         {
            _loc2_ = param1 - _SafeStr_4614;
            _loc6_ = 80 * _loc2_ + _SafeStr_4875.width;
            _loc3_ = _SafeStr_5038.getSlice(getBackgroundSliceOffset(_SafeStr_4614),_loc6_);
            _SafeStr_7029 = 0;
         }
         _SafeStr_5529.x = _SafeStr_7029;
         if(_loc3_ != null)
         {
            _SafeStr_5529.width = _loc3_.width;
            _SafeStr_5529.height = _loc3_.height;
            _SafeStr_5529.bitmap = _loc3_.clone();
         }
      }
      
      private function repositionBackgroundSlice() : void
      {
         _SafeStr_5529.x = _SafeStr_7029 + _SafeStr_5896;
      }
      
      private function scrollToIndex(param1:int) : void
      {
         if(param1 < 0 || param1 >= _SafeStr_5166)
         {
            return;
         }
         if(_SafeStr_4903 != null && _SafeStr_4903.running)
         {
            return;
         }
         if(!areViewableEntityBitmapsInitialized())
         {
            _SafeStr_4614 = param1;
            enableScrollArrowsByViewIndex();
            return;
         }
         var _loc2_:int = _SafeStr_4614;
         _SafeStr_4614 = param1;
         if(areViewableBackgroundBitmapsInitialized())
         {
            _SafeStr_4614 = _loc2_;
            assignScrollableBackgroundSlice(param1);
            updateEntityVisibilities(true,param1 - _SafeStr_4614);
            _SafeStr_8491 = -(80 * (param1 - _SafeStr_4614)) / 10;
            _SafeStr_4903 = new Timer(10,10);
            _SafeStr_4903.addEventListener("timer",onAnimateScroll);
            _SafeStr_4903.addEventListener("timerComplete",onAnimateScroll);
            _SafeStr_4903.start();
         }
         else
         {
            _SafeStr_4614 = _loc2_;
         }
      }
      
      private function get maxScrollRightIndex() : int
      {
         return _maximumEntities - 7;
      }
      
      private function enableScrollArrowsByViewIndex() : void
      {
         if(_SafeStr_4614 > 0)
         {
            _SafeStr_6102.activate();
         }
         else
         {
            _SafeStr_6102.deactivate();
         }
         if(_SafeStr_4614 < Math.min(_SafeStr_5166 - 3 - 1,maxScrollRightIndex))
         {
            _SafeStr_5894.activate();
         }
         else
         {
            _SafeStr_5894.deactivate();
         }
      }
      
      private function updateEntityVisibilities(param1:Boolean = false, param2:int = 0) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(_entityWindows != null)
         {
            _loc4_ = _SafeStr_4614 - 1;
            if(param1 && param2 < 0)
            {
               _loc4_ += param2;
            }
            _loc3_ = _SafeStr_4614 + 7 + 1;
            if(param1 && param2 > 0)
            {
               _loc3_ += param2;
            }
            _loc5_ = 0;
            while(_loc5_ < _entityWindows.length)
            {
               if(_loc5_ < _loc4_ || _loc5_ > _loc3_)
               {
                  _entityWindows[_loc5_].visible = false;
               }
               else
               {
                  _entityWindows[_loc5_].visible = true;
                  if(_loc5_ == _loc4_ || _loc5_ == _loc3_)
                  {
                     _entityWindows[_loc5_].getChildByName("entity_mouse_region").visible = false;
                  }
                  else if(_states[_loc5_] == 0)
                  {
                     _entityWindows[_loc5_].getChildByName("entity_mouse_region").visible = true;
                  }
               }
               _loc5_++;
            }
         }
      }
      
      private function onAnimateScroll(param1:TimerEvent) : void
      {
         switch(param1.type)
         {
            case "timer":
               _SafeStr_5896 += _SafeStr_8491;
               repositionBackgroundSlice();
               repositionEntityWrappers();
               break;
            case "timerComplete":
               _SafeStr_5896 = 0;
               if(_SafeStr_8491 > 0)
               {
                  _SafeStr_4614 -= 1;
               }
               else
               {
                  _SafeStr_4614 += 1;
               }
               assignCurrentBackgroundSlice();
               repositionEntityWrappers();
               enableScrollArrowsByViewIndex();
               updateEntityVisibilities();
               _SafeStr_4903.removeEventListener("timer",onAnimateScroll);
               _SafeStr_4903.removeEventListener("timerComplete",onAnimateScroll);
         }
      }
      
      private function scrollArrowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "button_left":
                  _SafeStr_8217 = true;
                  break;
               case "button_right":
                  _SafeStr_8275 = true;
            }
         }
         if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _SafeStr_8217 = false;
            _SafeStr_8275 = false;
         }
      }
      
      private function entityMouseRegionWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_1975 = null;
         if(param2.name == "entity_mouse_region")
         {
            _loc3_ = _entityWindows.indexOf(param2.parent as _SafeCls_1828);
            if(param1.type == "WME_CLICK")
            {
               _loc4_ = getQuestByEntityWindowIndex(_loc3_);
               if(_loc4_ != null)
               {
                  _questEngine.questController.questDetails.openDetails(_loc4_,true);
               }
            }
            if(param1.type == "WME_OVER")
            {
               updateEntityIndicatorPanel(_loc3_,true);
               _SafeStr_7948 = _loc3_;
            }
            if(param1.type == "WME_OUT")
            {
               updateEntityIndicatorPanel(_loc3_,false);
               _SafeStr_7948 = -1;
            }
         }
      }
      
      private function getQuestByEntityWindowIndex(param1:int) : _SafeCls_1975
      {
         for each(var _loc2_ in _SafeStr_5897)
         {
            if(_loc2_.sortOrder - 1 == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function update(param1:uint) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:_SafeCls_2254 = null;
         var _loc3_:Number = NaN;
         if(_entityWindows != null && _SafeStr_5686 != -1)
         {
            _loc5_ = int(CalendarEntityStateEnums.INDICATOR_COLOR[_states[_SafeStr_5686]]);
            _loc4_ = _SafeStr_7134 % 2000 / 2000;
            _loc4_ -= 1;
            _loc4_ = Math.abs(2 * (_loc4_ > 0.5 ? _loc4_ : _loc4_));
            _loc2_ = _SafeCls_2254(_entityWindows[_SafeStr_5686].findChildByName("entity_indicator"));
            if(_loc2_)
            {
               _loc3_ = _loc4_ * 100;
               if(_SafeStr_7948 == _SafeStr_5686)
               {
                  _loc3_ += 20;
               }
               _loc2_.color = adjustBrightness(_loc5_,_loc3_);
            }
            _SafeStr_7134 += param1;
         }
         if(_SafeStr_4903 != null)
         {
            if(_SafeStr_8217 && !_SafeStr_4903.running && _SafeStr_5896 == 0)
            {
               if(_SafeStr_4614 > 0 && !_SafeStr_6102.isInactive())
               {
                  scrollToIndex(_SafeStr_4614 - 1);
               }
            }
            if(_SafeStr_8275 && !_SafeStr_4903.running && _SafeStr_5896 == 0)
            {
               if(_SafeStr_4614 < _highestAvailableQuestIndex && !_SafeStr_5894.isInactive())
               {
                  scrollToIndex(_SafeStr_4614 + 1);
               }
            }
         }
      }
      
      private function startFlashingAtIndex(param1:int) : void
      {
         if(param1 < 0 || param1 >= _SafeStr_5166)
         {
            return;
         }
         _SafeStr_5686 = param1;
         _SafeStr_7134 = 0;
      }
      
      private function stopFlashing() : void
      {
         _SafeStr_5686 = -1;
      }
      
      private function onDateRefreshTimer(param1:TimerEvent) : void
      {
         var _loc2_:Date = new Date();
         if(_SafeStr_6717 != _loc2_.getDate())
         {
            _questEngine.requestSeasonalQuests();
         }
         _SafeStr_6717 = _loc2_.getDate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_4471 = "_-G23"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4614 = "_-V1u"
 * @identifier _SafeStr_4875 = "_-92W"
 * @identifier _SafeStr_4903 = "_-zv"
 * @identifier _SafeStr_5038 = "_-cn"
 * @identifier _SafeStr_5166 = "_-K2O"
 * @identifier _SafeStr_5529 = "_-9K"
 * @identifier _SafeStr_5686 = "_-d1a"
 * @identifier _SafeStr_5894 = "_-X2j"
 * @identifier _SafeStr_5896 = "_-a2i"
 * @identifier _SafeStr_5897 = "_-S20"
 * @identifier _SafeStr_6102 = "_-62W"
 * @identifier _SafeStr_6250 = "_-Q2t"
 * @identifier _SafeStr_6717 = "_-wG"
 * @identifier _SafeStr_7029 = "_-PI"
 * @identifier _SafeStr_7107 = "_-E2H"
 * @identifier _SafeStr_7134 = "_-41q"
 * @identifier _SafeStr_7948 = "_-G18"
 * @identifier _SafeStr_8217 = "_-L2C"
 * @identifier _SafeStr_8275 = "_-j1C"
 * @identifier _SafeStr_8430 = "_-W1D"
 * @identifier _SafeStr_8491 = "_-Nw"
 * @identifier _SafeStr_8868 = "_-Q2y"
 * @identifier _SafeStr_10641 = "_-e1O"
 * @identifier _SafeStr_11743 = "_-nn"
 */
