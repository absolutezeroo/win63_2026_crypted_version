package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.notifications.feed.NotificationView;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_2446;
   
   public class StreamPane extends AbstractPane
   {
      
      private var _SafeStr_4652:IItemListWindow;
      
      public function StreamPane(param1:String, param2:NotificationView, param3:_SafeCls_1828)
      {
         super(param1,param2,param3,1);
         _SafeStr_4652 = _window.findChildByName("list") as IItemListWindow;
      }
      
      override public function dispose() : void
      {
         _SafeStr_4652 = null;
         super.dispose();
      }
      
      public function addItem(param1:_SafeCls_2446) : void
      {
         _SafeStr_4652.addListItem(param1.window);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2446 = "_-G2V"
 * @identifier _SafeStr_4652 = "_-W2w"
 */
