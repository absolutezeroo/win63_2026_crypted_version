package com.sulake.habbo.messenger.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class MessengerHabbiconPickerSectionView implements _SafeCls_47
   {
      
      private static const GRID_COLUMNS:int = 5;
      
      private static const SLOT_SIZE:int = 45;
      
      private static const SLOT_SPACING:int = 2;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6310:Vector.<MessengerHabbiconPickerTileView>;
      
      private var _SafeStr_4778:String;
      
      private var _key:String;
      
      private var _disposed:Boolean;
      
      public function MessengerHabbiconPickerSectionView(param1:_SafeCls_1828, param2:String, param3:String, param4:String, param5:Array, param6:Function, param7:_SafeCls_63, param8:Function, param9:Function)
      {
         var _loc15_:_SafeCls_1828 = null;
         var _loc14_:MessengerHabbiconPickerEntry = null;
         var _loc12_:MessengerHabbiconPickerTileView = null;
         var _loc10_:int = 0;
         var _loc13_:int = 0;
         var _loc16_:int = 0;
         var _loc11_:int = 0;
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_6310 = new Vector.<MessengerHabbiconPickerTileView>(0);
         _SafeStr_4778 = param2;
         _key = param3;
         sectionTitle.caption = param4;
         _loc15_ = habbiconGrid.getGridItemAt(0) as _SafeCls_1828;
         habbiconGrid.removeGridItems();
         _loc10_ = int(param5.length);
         _loc13_ = Math.max(1,Math.ceil(_loc10_ / 5));
         _loc16_ = _loc13_ * 5;
         _loc11_ = 0;
         while(_loc11_ < _loc16_)
         {
            _loc14_ = _loc11_ < _loc10_ ? param5[_loc11_] : null;
            _loc12_ = new MessengerHabbiconPickerTileView(_loc15_,_loc14_,param6,param7,param8,param9);
            _SafeStr_6310.push(_loc12_);
            habbiconGrid.addGridItem(_loc12_.window);
            _loc11_++;
         }
         habbiconGrid.height = _loc13_ * 45 + (_loc13_ - 1) * 2;
         _window.height = 20 + habbiconGrid.height + 2;
         _loc15_.dispose();
         _window.visible = true;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function clearUnseenCounterForHabbicon(param1:int) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_6310)
         {
            _loc2_.clearUnseenCounterForHabbicon(param1);
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(_disposed)
         {
            return;
         }
         for each(_loc1_ in _SafeStr_6310)
         {
            _loc1_.dispose();
         }
         _SafeStr_6310.length = 0;
         if(_window != null)
         {
            if(_window.parent != null)
            {
               _SafeCls_1828(_window.parent).removeChild(_window);
            }
            _window.dispose();
            _window = null;
         }
         _SafeStr_6310 = null;
         _SafeStr_4778 = null;
         _key = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get sectionTitle() : ITextWindow
      {
         return _window.findChildByName("section_title") as ITextWindow;
      }
      
      private function get habbiconGrid() : IItemGridWindow
      {
         return _window.findChildByName("habbicon_grid") as IItemGridWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6310 = "_-32f"
 */
