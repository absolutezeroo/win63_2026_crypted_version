package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   
   public class HabbiconCollectionTrayView implements _SafeCls_47
   {
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6891:_SafeCls_1828;
      
      private var _SafeStr_6757:_SafeCls_1828;
      
      private var _SafeStr_7482:Function;
      
      private var _SafeStr_6463:Vector.<HabbiconCollectionTrayGroupView>;
      
      private var _disposed:Boolean;
      
      public function HabbiconCollectionTrayView(param1:HabbiconController, param2:_SafeCls_1828, param3:_SafeCls_1828, param4:_SafeCls_1828, param5:Function)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2;
         _SafeStr_6891 = param3;
         _SafeStr_6757 = param4;
         _SafeStr_7482 = param5;
         _SafeStr_6463 = new Vector.<HabbiconCollectionTrayGroupView>(0);
         removeTemplatesFromLayout();
      }
      
      public function refresh(param1:String, param2:Vector.<HabbiconSetModel>) : void
      {
         var _loc4_:HabbiconCollectionTrayGroupView = null;
         clearGroupViews();
         var _loc3_:Boolean = param1 == "favourited";
         trayTitle.text = _loc3_ ? "${habbicon_book.tab.favourited}" : "${habbicon_book.tab.owned}";
         traySummary.text = resolveSummaryText(_loc3_,param2);
         if(param2 != null)
         {
            for each(var _loc5_ in param2)
            {
               if(_loc5_ != null)
               {
                  _loc4_ = new HabbiconCollectionTrayGroupView(_SafeStr_6891,_SafeStr_6757,_SafeStr_4593,_SafeStr_7482);
                  _loc4_.initialize(_loc5_);
                  trayGroupList.addListItem(_loc4_.window);
                  _SafeStr_6463.push(_loc4_);
               }
            }
         }
         trayGroupList.scrollV = 0;
         _window.visible = true;
      }
      
      public function refreshEntry(param1:HabbiconEntryModel) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc2_ in _SafeStr_6463)
         {
            if(matchesEntryGroup(_loc2_.group,param1))
            {
               _loc2_.refreshEntry(param1);
               return;
            }
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         clearGroupViews();
         _SafeStr_4593 = null;
         _window = null;
         _SafeStr_6891 = null;
         _SafeStr_6757 = null;
         _SafeStr_7482 = null;
         _SafeStr_6463 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function clearGroupViews() : void
      {
         for each(var _loc1_ in _SafeStr_6463)
         {
            _loc1_.dispose();
         }
         _SafeStr_6463.length = 0;
      }
      
      private function removeTemplatesFromLayout() : void
      {
         if(trayGroupList.getListItemIndex(_SafeStr_6891) > -1)
         {
            trayGroupList.removeListItem(_SafeStr_6891);
         }
      }
      
      private function resolveSummaryText(param1:Boolean, param2:Vector.<HabbiconSetModel>) : String
      {
         if(param2 == null || param2.length == 0)
         {
            return param1 ? "${habbicon_book.tray.empty.favourited}" : "${habbicon_book.tray.empty.owned}";
         }
         return _SafeStr_4593.localizationManager.getLocalizationWithParams(param1 ? "habbicon_book.tray.favourited.summary" : "habbicon_book.tray.owned.summary","","count",countEntries(param2));
      }
      
      private function countEntries(param1:Vector.<HabbiconSetModel>) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in param1)
         {
            if(_loc3_ != null && _loc3_.habbicons != null)
            {
               _loc2_ += _loc3_.habbicons.length;
            }
         }
         return _loc2_;
      }
      
      private function matchesEntryGroup(param1:HabbiconSetModel, param2:HabbiconEntryModel) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         if(param1.collectionId == param2.collectionId)
         {
            return true;
         }
         return param2.collectionTitle != null && param1.title == param2.collectionTitle;
      }
      
      private function get trayTitle() : ITextWindow
      {
         return _window.findChildByName("tray_title") as ITextWindow;
      }
      
      private function get traySummary() : ITextWindow
      {
         return _window.findChildByName("tray_summary") as ITextWindow;
      }
      
      private function get trayGroupList() : IItemListWindow
      {
         return _window.findChildByName("tray_group_list") as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6463 = "_-tw"
 * @identifier _SafeStr_6757 = "_-12V"
 * @identifier _SafeStr_6891 = "_-T1T"
 * @identifier _SafeStr_7482 = "_-Ht"
 */
