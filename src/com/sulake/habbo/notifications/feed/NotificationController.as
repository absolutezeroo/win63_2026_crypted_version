package com.sulake.habbo.notifications.feed
{
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.notifications.feed.data.GenericNotificationItemData;
   import com.sulake.habbo.notifications.feed.view.content.EntityFactory;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_2446;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class NotificationController
   {
      
      private var _SafeStr_4617:HabboNotifications;
      
      private var _SafeStr_5539:NotificationView;
      
      private var _SafeStr_5527:FeedSettings;
      
      private var _SafeStr_6626:EntityFactory;
      
      public function NotificationController(param1:HabboNotifications)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_5527 = new FeedSettings(this);
         _SafeStr_5539 = new NotificationView(this,param1);
         _SafeStr_6626 = new EntityFactory();
         _SafeStr_4617.roomSessionManager.events.addEventListener("RSE_CREATED",roomSessionStateEventHandler);
         _SafeStr_4617.roomSessionManager.events.addEventListener("RSE_STARTED",roomSessionStateEventHandler);
         _SafeStr_4617.roomSessionManager.events.addEventListener("RSE_ENDED",roomSessionStateEventHandler);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5539)
         {
            _SafeStr_5539.dispose();
            _SafeStr_5539 = null;
         }
         _SafeStr_4617.roomSessionManager.events.removeEventListener("RSE_CREATED",roomSessionStateEventHandler);
         _SafeStr_4617.roomSessionManager.events.removeEventListener("RSE_STARTED",roomSessionStateEventHandler);
         _SafeStr_4617.roomSessionManager.events.removeEventListener("RSE_ENDED",roomSessionStateEventHandler);
         _SafeStr_4617 = null;
         if(_SafeStr_5527)
         {
            _SafeStr_5527.dispose();
            _SafeStr_5527 = null;
         }
         if(_SafeStr_6626)
         {
            _SafeStr_6626.dispose();
            _SafeStr_6626 = null;
         }
      }
      
      private function roomSessionStateEventHandler(param1:RoomSessionEvent) : void
      {
         switch(param1.type)
         {
            case "RSE_CREATED":
            case "RSE_STARTED":
            case "RSE_ENDED":
               if(_SafeStr_5539)
               {
                  _SafeStr_5539.setGameMode(param1.session.isGameSession);
               }
         }
      }
      
      public function setFeedEnabled(param1:Boolean) : void
      {
         if(_SafeStr_5539)
         {
            _SafeStr_5539.setViewEnabled(param1);
         }
      }
      
      public function getSettings() : FeedSettings
      {
         return _SafeStr_5527;
      }
      
      public function updateFeedCategoryFiltering() : void
      {
      }
      
      public function addFeedItem(param1:int, param2:GenericNotificationItemData) : void
      {
         var _loc3_:_SafeCls_2446 = _SafeStr_6626.createNotificationEntity(param2);
         _SafeStr_5539.addNotificationFeedItem(param1,_loc3_);
      }
      
      public function executeAction(param1:String) : void
      {
         if(param1.indexOf("http") == 0)
         {
            HabboWebTools.openWebPage(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2446 = "_-G2V"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_5527 = "_-iW"
 * @identifier _SafeStr_5539 = "_-6"
 * @identifier _SafeStr_6626 = "_-I1X"
 */
