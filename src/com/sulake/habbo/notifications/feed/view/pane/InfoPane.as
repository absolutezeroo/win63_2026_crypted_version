package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.notifications.feed.NotificationView;
   
   public class InfoPane extends AbstractPane
   {
      
      public function InfoPane(param1:String, param2:NotificationView, param3:_SafeCls_1828)
      {
         super(param1,param2,param3,2);
         (_window.findChildByName("info_ok") as _SafeCls_2168).addEventListener("WME_CLICK",onOkClick);
      }
      
      override public function dispose() : void
      {
         var _loc1_:_SafeCls_2168 = null;
         super.dispose();
         if(_window)
         {
            _loc1_ = _window.findChildByName("info_ok") as _SafeCls_2168;
            if(_loc1_)
            {
               _loc1_.removeEventListener("WME_CLICK",onOkClick);
               _loc1_ = null;
            }
         }
      }
      
      private function onOkClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4684.closePaneLevel(2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeStr_4684 = "_-V2g"
 */
