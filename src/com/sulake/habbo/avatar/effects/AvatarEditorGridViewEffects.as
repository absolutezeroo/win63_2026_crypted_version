package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_3781;
   import com.sulake.habbo.avatar.common.*;
   
   public class AvatarEditorGridViewEffects implements _SafeCls_3071
   {
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_9655:Boolean = true;
      
      private var _SafeStr_4570:_SafeCls_2660;
      
      private var _SafeStr_7619:String;
      
      private var _SafeStr_5336:IItemGridWindow;
      
      private var _effectItems:Vector.<AvatarEditorGridItemEffect>;
      
      private var _SafeStr_6873:_SafeCls_1728;
      
      private var _SafeStr_5263:_SafeCls_1728;
      
      public function AvatarEditorGridViewEffects(param1:_SafeCls_1828)
      {
         super();
         _SafeStr_4550 = param1;
         _SafeStr_5336 = _SafeStr_4550.findChildByName("thumbs") as IItemGridWindow;
         _SafeStr_6873 = _SafeStr_4550.findChildByName("content_notification");
         _SafeStr_5263 = _SafeStr_4550.findChildByName("content_title");
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5336)
         {
            _SafeStr_5336.dispose();
            _SafeStr_5336 = null;
         }
         _SafeStr_4570 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      public function initFromList(param1:_SafeCls_2660, param2:String) : void
      {
         var _loc5_:AvatarEditorGridItemEffect = null;
         _SafeStr_4570 = param1;
         _SafeStr_7619 = param2;
         _SafeStr_4550.visible = true;
         var _loc3_:Array = EffectsModel(_SafeStr_4570).effects;
         _SafeStr_5336.removeGridItems();
         _effectItems = new Vector.<AvatarEditorGridItemEffect>();
         if(_loc3_.length == 0)
         {
            _SafeStr_5263.visible = true;
            _SafeStr_6873.visible = true;
         }
         else
         {
            _SafeStr_6873.visible = false;
            _SafeStr_5263.visible = false;
            _loc5_ = new AvatarEditorGridItemEffect(null,_SafeStr_4570.controller.manager.windowManager,_SafeStr_4570.controller.manager.assets);
            addGridItem(_loc5_);
            for each(var _loc4_ in _loc3_)
            {
               _loc5_ = new AvatarEditorGridItemEffect(_loc4_,_SafeStr_4570.controller.manager.windowManager,_SafeStr_4570.controller.manager.assets);
               addGridItem(_loc5_);
            }
         }
         showPalettes(0);
         _SafeStr_9655 = false;
      }
      
      private function addGridItem(param1:AvatarEditorGridItemEffect) : void
      {
         param1.window.procedure = partEventProc;
         _effectItems.push(param1);
         _SafeStr_5336.addGridItem(param1.window);
      }
      
      public function showPalettes(param1:int) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4550.findChildByName("palette0");
         var _loc2_:_SafeCls_1728 = _SafeStr_4550.findChildByName("palette1");
         _loc3_.visible = false;
         _loc2_.visible = false;
      }
      
      public function get firstView() : Boolean
      {
         return _SafeStr_9655;
      }
      
      public function updateSelection(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _effectItems.length)
         {
            _effectItems[param1].selected = param2;
         }
      }
      
      public function getGridIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _effectItems.length)
         {
            if(_effectItems[_loc2_].effectType == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      private function partEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_DOWN")
         {
            _loc3_ = _SafeStr_5336.getGridItemIndex(param1.window);
            _SafeStr_4570.selectPart(_SafeStr_7619,_loc3_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_3071 = "_-Af"
 * @identifier _SafeCls_3781 = "_-LT"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_5336 = "_-V1k"
 * @identifier _SafeStr_6873 = "_-Tx"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_9655 = "_-D2n"
 */
