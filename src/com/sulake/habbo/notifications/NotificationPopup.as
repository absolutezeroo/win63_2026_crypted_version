package com.sulake.habbo.notifications
{
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class NotificationPopup implements _SafeCls_47
   {
      
      private var _notifications:HabboNotifications;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _SafeStr_4778:String;
      
      private var _parameters:_SafeCls_481;
      
      public function NotificationPopup(param1:HabboNotifications, param2:String, param3:_SafeCls_481)
      {
         var _loc7_:_SafeCls_1728 = null;
         var _loc8_:_SafeCls_1728 = null;
         super();
         _notifications = param1;
         _SafeStr_4778 = param2;
         _parameters = param3;
         var _loc10_:String = getNotificationPart("title",true);
         var _loc11_:String = getNotificationPart("message",true).replace(/\\r/g,"\r");
         var _loc6_:String = getNotificationPart("linkUrl",false);
         var _loc4_:String = null;
         var _loc5_:Boolean = _loc6_ != null && _loc6_.substr(0,6) == "event:";
         if(_loc6_ != null)
         {
            _loc4_ = getNotificationPart("linkTitle",false);
            if(_loc4_ == null)
            {
               _loc4_ = _loc6_;
            }
         }
         var _loc12_:_SafeCls_1742 = _notifications.assets.getAssetByName("layout_notification_popup_xml");
         _SafeStr_4929 = _notifications.windowManager.buildModalDialogFromXML(_loc12_.content as XML);
         var _loc9_:_SafeCls_1828 = _SafeStr_4929.rootWindow as _SafeCls_1828;
         _loc9_.procedure = windowProcedure;
         _loc9_.caption = _loc10_;
         if(_loc6_ != null)
         {
            if(_loc5_)
            {
               _loc7_ = _loc9_.findChildByName("action");
               _loc7_.visible = true;
               _loc7_.caption = _loc4_;
            }
            else
            {
               _loc8_ = _loc9_.findChildByName("link");
               _loc8_.visible = true;
               _loc8_.caption = _loc4_;
            }
         }
         _loc9_.findChildByName("message").caption = _loc11_;
         IStaticBitmapWrapperWindow(_loc9_.findChildByName("illustration")).assetUri = _notifications.getNotificationImageUrl(param3,param2);
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4929.dispose();
         _SafeStr_4929 = null;
         _notifications = null;
         _SafeStr_4778 = null;
         _parameters = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4929 == null;
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(disposed)
         {
            return;
         }
         switch(param1.type)
         {
            case "WME_CLICK":
               switch(param2.name)
               {
                  case "header_button_close":
                     dispose();
                     break;
                  case "action":
                     _notifications.createLinkEvent(getNotificationPart("linkUrl",false).substr(6));
                     dispose();
                     break;
                  case "link":
                     HabboWebTools.openWebPage(getNotificationPart("linkUrl",false),"habboMain");
               }
               break;
            case "WE_RESIZED":
               if(param2.name == "illustration")
               {
                  param2.parent.limits.minHeight = param2.height;
               }
         }
      }
      
      private function getNotificationPart(param1:String, param2:Boolean) : String
      {
         return _notifications.getNotificationPart(_parameters,_SafeStr_4778,param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4929 = "_-T1i"
 */
