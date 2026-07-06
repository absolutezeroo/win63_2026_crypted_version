package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   
   public class HabbiconSetPageView implements _SafeCls_47
   {
      
      private static const VISIBLE_SLOT_COUNT:int = 20;
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6757:_SafeCls_1828;
      
      private var _emptyTileTemplate:_SafeCls_1828;
      
      private var _SafeStr_7482:Function;
      
      private var _SafeStr_4833:HabbiconSetModel;
      
      private var _progressView:HabbiconProgressBarView;
      
      private var _SafeStr_5737:HabbiconRewardPanelView;
      
      private var _tiles:Vector.<HabbiconTileView>;
      
      private var _emptySlots:Vector.<_SafeCls_1828>;
      
      private var _disposed:Boolean;
      
      public function HabbiconSetPageView(param1:HabbiconController, param2:_SafeCls_1828, param3:_SafeCls_1828, param4:_SafeCls_1828, param5:Function)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2;
         _SafeStr_6757 = param3;
         _emptyTileTemplate = param4;
         _SafeStr_7482 = param5;
         _progressView = new HabbiconProgressBarView(setProgressBar);
         _SafeStr_5737 = new HabbiconRewardPanelView(_SafeStr_4593,_window,_SafeStr_7482);
         _tiles = new Vector.<HabbiconTileView>(0);
         _emptySlots = new Vector.<_SafeCls_1828>(0);
      }
      
      public function refresh(param1:HabbiconSetModel, param2:Boolean) : void
      {
         var _loc4_:HabbiconTileView = null;
         _SafeStr_4833 = param1;
         recycleTiles();
         if(_SafeStr_4833 == null)
         {
            _window.visible = false;
            setTitle.text = "";
            setDescription.text = "";
            _progressView.setRatio(0,false);
            setProgressText.text = "";
            _SafeStr_5737.refresh(null,false);
            return;
         }
         _window.visible = true;
         setTitle.text = _SafeStr_4833.title;
         setDescription.text = _SafeStr_4833.description;
         _progressView.setRatio(_SafeStr_4833.progressRatio,param2);
         setProgressText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("habbicon_book.set_progress.count","","collected",_SafeStr_4833.completed,"total",_SafeStr_4833.total);
         for each(var _loc3_ in _SafeStr_4833.habbicons)
         {
            _loc4_ = HabbiconTileView.claim(_SafeStr_6757);
            _loc4_.initialize(_SafeStr_4593,_loc3_,_SafeStr_7482);
            setGrid.addGridItem(_loc4_.window);
            _tiles.push(_loc4_);
         }
         addEmptySlots(_tiles.length);
         _SafeStr_5737.refresh(_SafeStr_4833,param2);
      }
      
      public function refreshEntry(param1:HabbiconEntryModel) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc2_ in _tiles)
         {
            if(_loc2_.item != null && _loc2_.item.habbiconId == param1.habbiconId)
            {
               _loc2_.refresh(param1);
               return;
            }
         }
      }
      
      public function refreshProgress(param1:HabbiconSetModel, param2:Boolean) : void
      {
         _SafeStr_4833 = param1;
         if(_SafeStr_4833 == null)
         {
            _progressView.setRatio(0,false);
            setProgressText.text = "";
            return;
         }
         _progressView.setRatio(_SafeStr_4833.progressRatio,param2);
         setProgressText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("habbicon_book.set_progress.count","","collected",_SafeStr_4833.completed,"total",_SafeStr_4833.total);
      }
      
      public function refreshReward(param1:HabbiconSetModel, param2:Boolean) : void
      {
         _SafeStr_5737.refresh(param1,param2);
      }
      
      public function update(param1:uint) : void
      {
         _progressView.update(param1);
         _SafeStr_5737.update(param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         recycleTiles();
         if(_progressView != null)
         {
            _progressView.dispose();
            _progressView = null;
         }
         if(_SafeStr_5737 != null)
         {
            _SafeStr_5737.dispose();
            _SafeStr_5737 = null;
         }
         _SafeStr_4593 = null;
         _window = null;
         _SafeStr_6757 = null;
         _emptyTileTemplate = null;
         _SafeStr_7482 = null;
         _SafeStr_4833 = null;
         _tiles = null;
         _emptySlots = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function recycleTiles() : void
      {
         setGrid.removeGridItems();
         for each(var _loc2_ in _tiles)
         {
            HabbiconTileView.release(_loc2_);
         }
         _tiles.length = 0;
         for each(var _loc1_ in _emptySlots)
         {
            _loc1_.dispose();
         }
         _emptySlots.length = 0;
      }
      
      private function addEmptySlots(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_1828 = null;
         var _loc2_:int = Math.max(0,20 - param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = _emptyTileTemplate.clone() as _SafeCls_1828;
            _loc3_.visible = true;
            setGrid.addGridItem(_loc3_);
            _emptySlots.push(_loc3_);
            _loc4_++;
         }
      }
      
      private function get setTitle() : ITextWindow
      {
         return _window.findChildByName("set_title") as ITextWindow;
      }
      
      private function get setDescription() : ITextWindow
      {
         return _window.findChildByName("set_description") as ITextWindow;
      }
      
      private function get setProgressBar() : _SafeCls_1828
      {
         return _window.findChildByName("set_progress_bar") as _SafeCls_1828;
      }
      
      private function get setProgressText() : ITextWindow
      {
         return _window.findChildByName("set_progress_text") as ITextWindow;
      }
      
      private function get setGrid() : IItemGridWindow
      {
         return _window.findChildByName("set_grid") as IItemGridWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4833 = "_-Ep"
 * @identifier _SafeStr_5737 = "_-kU"
 * @identifier _SafeStr_6757 = "_-12V"
 * @identifier _SafeStr_7482 = "_-Ht"
 */
