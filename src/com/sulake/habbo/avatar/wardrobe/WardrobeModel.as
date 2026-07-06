package com.sulake.habbo.avatar.wardrobe
{
   import _SafePkg_1759._SafeCls_4212;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.common.ISideContentModel;
   
   public class WardrobeModel implements ISideContentModel
   {
      
      private var _SafeStr_4593:HabboAvatarEditor;
      
      private var _SafeStr_4550:WardrobeView;
      
      private var _SafeStr_4648:_SafeCls_481;
      
      private var _SafeStr_4755:Boolean = false;
      
      public function WardrobeModel(param1:HabboAvatarEditor)
      {
         super();
         _SafeStr_4593 = param1;
      }
      
      public function get availableSlots() : int
      {
         return _SafeStr_4593.manager.getInteger("avatareditor.wardrobe.slots",10);
      }
      
      public function dispose() : void
      {
         _SafeStr_4593 = null;
         for each(var _loc1_ in _SafeStr_4648)
         {
            _loc1_.dispose();
            _loc1_ = null;
         }
         _SafeStr_4648 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _SafeStr_4755 = false;
      }
      
      public function reset() : void
      {
         _SafeStr_4755 = false;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
         }
         _SafeStr_4550 = new WardrobeView(this);
         if(_SafeStr_4593.handler != null)
         {
            _SafeStr_4593.handler.getWardrobe();
         }
         if(_SafeStr_4648)
         {
            for each(var _loc2_ in _SafeStr_4648)
            {
               _loc2_.dispose();
               _loc2_ = null;
            }
         }
         _SafeStr_4648 = new _SafeCls_481();
         _loc1_ = 1;
         while(_loc1_ <= availableSlots)
         {
            _SafeStr_4648.add(_loc1_,new WardrobeSlot(_SafeStr_4550.slotTemplate,_SafeStr_4593,_loc1_,isSlotEnabled(_loc1_)));
            _loc1_++;
         }
         _SafeStr_4755 = true;
         updateView();
      }
      
      public function get controller() : HabboAvatarEditor
      {
         return _SafeStr_4593;
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            init();
         }
         return _SafeStr_4550.getWindowContainer();
      }
      
      private function updateView() : void
      {
         _SafeStr_4550.update();
      }
      
      public function updateSlots(param1:int, param2:Array) : void
      {
         var _loc3_:WardrobeSlot = null;
         if(!_SafeStr_4755)
         {
            return;
         }
         if(!param2)
         {
            ErrorReportStorage.addDebugData("WardrobeModel","updateSlots: outfits is null!");
         }
         if(!_SafeStr_4648)
         {
            ErrorReportStorage.addDebugData("WardrobeModel","updateSlots: _slots is null!");
         }
         for each(var _loc4_ in param2)
         {
            _loc3_ = _SafeStr_4648.getValue(_loc4_.slotId) as WardrobeSlot;
            if(_loc3_)
            {
               _loc3_.update(_loc4_.figureString,_loc4_.gender,isSlotEnabled(_loc3_.id));
            }
         }
      }
      
      private function isSlotEnabled(param1:int) : Boolean
      {
         if(param1 <= 5)
         {
            return _SafeStr_4593.manager.sessionData.hasClub;
         }
         return _SafeStr_4593.manager.sessionData.hasVip;
      }
      
      public function get slots() : Array
      {
         return _SafeStr_4648.getValues();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4212 = "_-024"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4648 = "_-Id"
 * @identifier _SafeStr_4755 = "_-827"
 */
