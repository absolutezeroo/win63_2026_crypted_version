package com.sulake.habbo.ui.widget.furniture.requirementsmissing
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.inventory._SafeCls_1973;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.CustomUserNotificationWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class CustomUserNotificationWidget extends RoomWidgetBase
   {
      
      public static const TYPE_VIPHOPPER:String = "viphopper";
      
      public static const _SafeStr_10535:String = "vipgate";
      
      public static const TYPE_COSTUMEHOPPER:String = "costumehopper";
      
      public static const TYPE_RESPECT_VOTE_FAILED_NO_STAGE:String = "respectfailedstage";
      
      public static const _SafeStr_10861:String = "respectfailedaudience";
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5229:CustomUserNotificationWidgetHandler;
      
      public function CustomUserNotificationWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_5229 = CustomUserNotificationWidgetHandler(param1);
         _SafeStr_5229.widget = this;
      }
      
      public function open(param1:String = "") : void
      {
         if(!_window)
         {
            switch(param1)
            {
               case "viphopper":
                  buildWindow("viprequired_xml");
                  setVipRequiredSpecificLocalization("viphopper");
                  break;
               case "vipgate":
                  buildWindow("viprequired_xml");
                  setVipRequiredSpecificLocalization("gate");
                  break;
               case "costumehopper":
                  buildWindow("costumehopper_costumerequired_xml");
                  break;
               case "respectfailedstage":
                  buildWindow("respect_giving_failed_notification_xml");
                  setText("stage");
                  setBitmapUrl("stage");
                  break;
               case "respectfailedaudience":
                  buildWindow("respect_giving_failed_notification_xml");
                  setText("audience");
                  setBitmapUrl("audience");
            }
            _window.center();
            _window.procedure = eventProc;
         }
      }
      
      private function buildWindow(param1:String) : void
      {
         _window = _SafeCls_2110(windowManager.buildFromXML(XML(assets.getAssetByName(param1).content)));
      }
      
      private function setVipRequiredSpecificLocalization(param1:String) : void
      {
         _window.findChildByName("title").caption = "${" + param1 + ".viprequired.title}";
         _window.findChildByName("bodytext").caption = "${" + param1 + ".viprequired.bodytext}";
      }
      
      private function setText(param1:String) : void
      {
         var _loc4_:String = "respect.giving.failed.no." + param1;
         var _loc2_:String = _SafeStr_5229.container.localization.getLocalization(_loc4_);
         var _loc3_:String = _SafeStr_5229.container.config.getProperty("respect.talent.show.min.audience");
         if(_loc3_)
         {
            _loc2_ = _loc2_.replace("%users%",_loc3_);
         }
         _window.findChildByName("body_txt").caption = _loc2_;
      }
      
      private function setBitmapUrl(param1:String) : void
      {
         var _loc3_:String = "${image.library.url}notifications/habbo_talent_show_" + param1 + ".png";
         var _loc2_:IStaticBitmapWrapperWindow = _window.content.getChildByName("respectFailedNotificationBitmap") as IStaticBitmapWrapperWindow;
         _loc2_.assetUri = _loc3_;
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function eventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Boolean = false;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "buy_vip":
                  if(_SafeStr_5229 != null && _SafeStr_5229.container != null)
                  {
                     _SafeStr_5229.container.catalog.openClubCenter();
                  }
                  close();
                  break;
               case "vip_benefits":
                  _SafeStr_5229.container.catalog.showVipBenefits();
                  break;
               case "buy_costumes":
                  _loc4_ = _SafeStr_5229.container.inventory.getAvatarEffects();
                  _loc5_ = false;
                  for each(var _loc3_ in _loc4_)
                  {
                     if(_loc3_.subType == 1)
                     {
                        _loc5_ = true;
                        break;
                     }
                  }
                  if(_loc5_)
                  {
                     _SafeStr_5229.container.avatarEditor.openEditor(0,null,null,true,null,"effects");
                     _SafeStr_5229.container.avatarEditor.loadOwnAvatarInEditor(0);
                  }
                  else
                  {
                     _SafeStr_5229.container.catalog.openCatalogPage("costumes");
                  }
                  close();
                  break;
               case "close":
                  close();
            }
            if(param2.tags.indexOf("close") != -1)
            {
               close();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1973 = "_-l1S"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_5229 = "_-Y2X"
 * @identifier _SafeStr_10535 = "_-n1e"
 * @identifier _SafeStr_10861 = "_-U2v"
 */
