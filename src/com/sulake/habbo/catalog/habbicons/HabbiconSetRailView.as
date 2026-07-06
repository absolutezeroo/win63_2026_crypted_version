package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   
   public class HabbiconSetRailView implements _SafeCls_47
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6964:_SafeCls_1828;
      
      private var _SafeStr_5365:Vector.<HabbiconSetRailRowView>;
      
      private var _SafeStr_4682:HabbiconSetModel;
      
      private var _SafeStr_7074:Function;
      
      private var _disposed:Boolean;
      
      public function HabbiconSetRailView(param1:_SafeCls_1828, param2:Function)
      {
         super();
         _window = param1;
         _SafeStr_7074 = param2;
         _SafeStr_5365 = new Vector.<HabbiconSetRailRowView>(0);
         _SafeStr_6964 = setRailList.removeListItem(setRailList.getListItemByName("set_row_template")) as _SafeCls_1828;
      }
      
      public function setSets(param1:Vector.<HabbiconSetModel>) : void
      {
         var _loc3_:HabbiconSetRailRowView = null;
         clearRows();
         for each(var _loc2_ in param1)
         {
            _loc3_ = new HabbiconSetRailRowView(_SafeStr_6964,_SafeStr_7074);
            _loc3_.initialize(_loc2_);
            _loc3_.setActive(_loc3_._SafeStr_8409 == _SafeStr_4682);
            setRailList.addListItem(_loc3_.window);
            _SafeStr_5365.push(_loc3_);
         }
      }
      
      public function setActiveSet(param1:HabbiconSetModel) : void
      {
         _SafeStr_4682 = param1;
         for each(var _loc2_ in _SafeStr_5365)
         {
            _loc2_.setActive(_loc2_._SafeStr_8409 == param1);
         }
      }
      
      public function refreshSet(param1:HabbiconSetModel, param2:Boolean) : void
      {
         for each(var _loc3_ in _SafeStr_5365)
         {
            if(_loc3_._SafeStr_8409 == param1 || _loc3_._SafeStr_8409.collectionId == param1.collectionId)
            {
               _loc3_.refreshProgress(param2);
               return;
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_5365)
         {
            _loc2_.update(param1);
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         clearRows();
         _SafeStr_6964.dispose();
         _SafeStr_6964 = null;
         _window = null;
         _SafeStr_4682 = null;
         _SafeStr_7074 = null;
         _SafeStr_5365 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function clearRows() : void
      {
         for each(var _loc1_ in _SafeStr_5365)
         {
            _loc1_.dispose();
         }
         _SafeStr_5365.length = 0;
      }
      
      private function get setRailList() : IItemListWindow
      {
         return _window.findChildByName("set_rail_list") as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4682 = "_-B2m"
 * @identifier _SafeStr_5365 = "_-717"
 * @identifier _SafeStr_6964 = "_-sa"
 * @identifier _SafeStr_7074 = "_-R25"
 * @identifier _SafeStr_8409 = "set"
 */
