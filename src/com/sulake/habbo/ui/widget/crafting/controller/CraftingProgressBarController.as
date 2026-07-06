package com.sulake.habbo.ui.widget.crafting.controller
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CraftingProgressBarController
   {
      
      private var _SafeStr_4549:CraftingWidget;
      
      private var _SafeStr_7201:Timer;
      
      private var _SafeStr_6031:Number;
      
      public function CraftingProgressBarController(param1:CraftingWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _SafeStr_7201 = new Timer(70);
         _SafeStr_7201.addEventListener("timer",onProgressTimerEvent);
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
      }
      
      private function setProgress(param1:Number) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1728 = container.findChildByName("btn_cancel");
         if(container ? container.findChildByName("bar") : null)
         {
            _loc3_ = null.parent;
            null.width = _loc2_.width * param1;
         }
      }
      
      private function onProgressTimerEvent(param1:TimerEvent) : void
      {
         var _temp_1:* = §§findproperty(_SafeStr_6031);
         setProgress(_SafeStr_6031 = _SafeStr_6031 + 0.02);
         if(_SafeStr_6031 >= 1)
         {
            hide();
            _SafeStr_4549.infoCtrl.onProgressBarComplete();
         }
      }
      
      public function hide() : void
      {
         if(_SafeStr_7201)
         {
            _SafeStr_7201.stop();
         }
         if(container)
         {
            container.visible = false;
            container.procedure = null;
         }
      }
      
      public function show() : void
      {
         _SafeStr_7201.start();
         _SafeStr_6031 = 0;
         if(container)
         {
            container.visible = true;
            container.procedure = onTriggered;
         }
      }
      
      private function onTriggered(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         _SafeStr_4549.infoCtrl.cancelCrafting();
      }
      
      private function get container() : _SafeCls_1828
      {
         if(!_SafeStr_4549 || !_SafeStr_4549.window)
         {
            return null;
         }
         return _SafeStr_4549.window.findChildByName("progress_bar") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_6031 = "_-kw"
 * @identifier _SafeStr_7201 = "_-lr"
 */
