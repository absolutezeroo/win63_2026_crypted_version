package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.notifications.feed.NotificationView;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_2446;
   
   public class NotificationsPane extends AbstractPane
   {
      
      private static const SECTIONS_LIST:String = "list";
      
      private static const _SafeStr_11196:String = "list_urgent";
      
      private static const _SafeStr_11544:String = "list_actions";
      
      private static const _SafeStr_11405:String = "list_persistent";
      
      private static const _SafeStr_10991:String = "list_notifications";
      
      private var _SafeStr_4652:IItemListWindow;
      
      public function NotificationsPane(param1:String, param2:NotificationView, param3:_SafeCls_1828)
      {
         super(param1,param2,param3,1);
         setUp();
      }
      
      override public function dispose() : void
      {
         _SafeStr_4652 = null;
         super.dispose();
      }
      
      private function setUp() : void
      {
         _SafeStr_4652 = _window.findChildByName("list") as IItemListWindow;
      }
      
      public function addItem(param1:int, param2:_SafeCls_2446) : void
      {
         var _loc3_:IItemListWindow = getSection(param1);
         _loc3_.addListItemAt(param2.window,0);
      }
      
      private function getSection(param1:int) : IItemListWindow
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 0:
               _loc2_ = "list_urgent";
               break;
            case 1:
               _loc2_ = "list_actions";
               break;
            case 2:
               _loc2_ = "list_persistent";
               break;
            case 3:
               _loc2_ = "list_notifications";
         }
         return _SafeStr_4652.getListItemByName(_loc2_) as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2446 = "_-G2V"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_10991 = "_-G1h"
 * @identifier _SafeStr_11196 = "_-W15"
 * @identifier _SafeStr_11405 = "_-P2T"
 * @identifier _SafeStr_11544 = "_-i9"
 */
