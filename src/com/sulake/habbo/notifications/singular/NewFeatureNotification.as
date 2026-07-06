package com.sulake.habbo.notifications.singular
{
   import _SafePkg_2684._SafeCls_3812;
   import _SafePkg_2435._SafeCls_3606;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_2433;
   import com.sulake.room.utils.ColorConverter;
   
   public class NewFeatureNotification implements _SafeCls_47
   {
      
      private static const FEATURE_TYPE_NORMAL:String = "normal";
      
      private static const FEATURE_TYPE_PROMO:String = "promo";
      
      private static const _SafeStr_10808:String = "countdown";
      
      private static const BG_COLOR_NORMAL:String = "#686661";
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private var _window:_SafeCls_1828;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_4683:_SafeCls_85;
      
      private var _SafeStr_6415:ITextWindow;
      
      private var _key:String;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_5267:Boolean;
      
      private var _SafeStr_5608:_SafeCls_3606;
      
      private var _notifications:HabboNotifications;
      
      private var _SafeStr_7369:String;
      
      private var _SafeStr_7155:String;
      
      private var _SafeStr_6161:Boolean;
      
      private var _SafeStr_6178:Boolean;
      
      private var _SafeStr_9774:int = 0;
      
      private var _SafeStr_5217:String = "normal";
      
      private var _disposed:Boolean;
      
      public function NewFeatureNotification(param1:_SafeCls_76, param2:_SafeCls_63, param3:IHabboToolbar, param4:_SafeCls_85, param5:HabboNotifications, param6:String)
      {
         super();
         if(!param1 || !param2)
         {
            return;
         }
         _key = param6;
         _toolbar = param3;
         _SafeStr_4683 = param4;
         _assets = param1;
         _windowManager = param2;
         _notifications = param5;
         _SafeStr_5267 = false;
         _SafeStr_5217 = getString("notifications.new_feature.type." + _key);
         if(_SafeStr_5217 == null || _SafeStr_5217.length == 0)
         {
            _SafeStr_5217 = "normal";
         }
         _SafeStr_7369 = getString("notifications.new_feature.expiry." + _key);
         _SafeStr_7155 = getString("notifications.new_feature.count_down_to." + _key);
         _SafeStr_6161 = _SafeStr_7369 != null && _SafeStr_7369.length > 0;
         _SafeStr_6178 = _SafeStr_5217 == "countdown" && _SafeStr_7155 != null && _SafeStr_7155.length > 0;
         if(_SafeStr_6161 || _SafeStr_6178)
         {
            _SafeStr_5608 = new _SafeCls_3606(onTime);
            param5.communication.addHabboConnectionMessageEvent(_SafeStr_5608);
            if(_SafeStr_6161)
            {
               param5.communication.connection.send(new _SafeCls_3812(_SafeStr_7369));
            }
            if(_SafeStr_6178)
            {
               param5.communication.connection.send(new _SafeCls_3812(_SafeStr_7155));
            }
         }
         else
         {
            _SafeStr_5267 = true;
            init();
         }
      }
      
      private function onTime(param1:_SafeCls_3606) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc3_:String = param1.getParser().timeStr;
         var _loc2_:int = param1.getParser().secondsUntil;
         if(_SafeStr_6161 && _loc3_ == _SafeStr_7369)
         {
            _SafeStr_6161 = false;
            if(_loc2_ <= 0)
            {
               dispose();
               return;
            }
         }
         if(_SafeStr_6178 && _loc3_ == _SafeStr_7155)
         {
            _SafeStr_6178 = false;
            _SafeStr_9774 = Math.max(0,_loc2_);
         }
         tryInitialize();
      }
      
      private function tryInitialize() : void
      {
         if(_SafeStr_5267 || _SafeStr_6161 || _SafeStr_6178)
         {
            return;
         }
         _SafeStr_5267 = true;
         if(_SafeStr_5608 != null)
         {
            _notifications.communication.removeHabboConnectionMessageEvent(_SafeStr_5608);
            _SafeStr_5608 = null;
         }
         init();
      }
      
      private function init() : void
      {
         var _loc2_:IRegionWindow = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc1_:XmlAsset = _assets.getAssetByName(_SafeStr_5217 == "normal" ? "new_feature_notification_xml" : "new_feature_notification_" + _SafeStr_5217 + "_xml") as XmlAsset;
         if(_loc1_ == null)
         {
            return;
         }
         _window = _windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
         if(_window == null)
         {
            return;
         }
         _window.procedure = eventHandler;
         _toolbar.extensionView.attachExtension("new_feature_" + _key,_window);
         if(_SafeStr_5217 == "normal")
         {
            _SafeStr_6415 = _window.findChildByName("cancel_link") as ITextWindow;
            _loc2_ = _window.findChildByName("cancel_link_region") as IRegionWindow;
         }
         else if(_SafeStr_5217 == "promo" || _SafeStr_5217 == "countdown")
         {
            _SafeStr_6415 = _window.findChildByName("desc") as ITextWindow;
            _loc2_ = _window as IRegionWindow;
         }
         if(_loc2_)
         {
            _loc2_.addEventListener("WME_OVER",onMouseOver);
            _loc2_.addEventListener("WME_OUT",onMouseOut);
         }
         if(_SafeStr_5217 == "countdown")
         {
            _loc3_ = _window.findChildByName("cancel_link_region");
            if(_loc3_ != null && !_loc3_.visible)
            {
               _loc3_.visible = true;
            }
         }
         initLayout();
      }
      
      private function initLayout() : void
      {
         var _loc3_:* = 0;
         var _loc1_:_SafeCls_2270 = null;
         var _loc4_:_SafeCls_2433 = null;
         var _loc2_:String = getString("notifications.new_feature.image." + _key);
         var _loc5_:String = getString("notifications.new_feature.color." + _key);
         if(_loc5_ == "")
         {
            _loc5_ = "#686661";
         }
         var _loc10_:ITextWindow = _window.findChildByName("desc") as ITextWindow;
         _loc10_.text = _SafeStr_4683.getLocalization("notifications.new_feature." + _key + ".desc");
         var _loc7_:IStaticBitmapWrapperWindow = _window.findChildByName("static_bitmap") as IStaticBitmapWrapperWindow;
         _loc7_.assetUri = _loc2_;
         var _loc8_:uint = ColorConverter.hexToUint(_loc5_);
         var _loc9_:_SafeCls_1728 = _window.findChildByName("border");
         if(_loc9_ == null)
         {
            _loc9_ = _window;
         }
         _loc9_.color = _loc8_;
         var _loc6_:uint = ColorConverter.rgbToHSL(_loc8_);
         var _loc11_:_SafeCls_2013 = _window.findChildByName("open_button") as _SafeCls_2013;
         if(_loc11_ != null)
         {
            _loc3_ = uint(255 - int((255 - (_loc6_ & 0xFF)) / 2) | _loc6_ & 0xFFFF00);
            _loc11_.color = ColorConverter.hslToRGB(_loc3_);
         }
         if(_SafeStr_5217 == "countdown")
         {
            _loc1_ = _window.findChildByName("countdown_widget") as _SafeCls_2270;
            if(_loc1_ != null)
            {
               _loc4_ = _SafeCls_2433(_loc1_.widget);
               _loc4_.seconds = _SafeStr_9774;
               _loc4_.running = true;
            }
         }
      }
      
      private function getBoolean(param1:String) : Boolean
      {
         return (_toolbar as _SafeCls_50).getBoolean(param1);
      }
      
      private function getString(param1:String) : String
      {
         return (_toolbar as _SafeCls_50).getProperty(param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_5608 != null)
         {
            _notifications.communication.removeHabboConnectionMessageEvent(_SafeStr_5608);
            _SafeStr_5608 = null;
         }
         if(_toolbar && _SafeStr_5267)
         {
            _toolbar.extensionView.detachExtension("new_feature_" + _key);
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _windowManager = null;
         _assets = null;
         _SafeStr_6415 = null;
         _toolbar = null;
         _notifications = null;
         _disposed = true;
      }
      
      private function eventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "open_button":
            case "main_region":
               openConfiguredLink();
               _loc3_ = _window.findChildByName("cancel_link_region");
               if(_loc3_ != null && !_loc3_.visible)
               {
                  _loc3_.visible = true;
               }
               break;
            case "cancel_link_region":
            case "cancel_link":
               dispose();
               return;
         }
      }
      
      private function openConfiguredLink() : void
      {
         var _loc2_:String = getString("notifications.new_feature.internal_link." + _key);
         if(_loc2_ != "")
         {
            (_toolbar as _SafeCls_50).context.createLinkEvent(_loc2_);
            return;
         }
         var _loc1_:String = getString("notifications.new_feature.external_link." + _key);
         if(_loc1_ != "")
         {
            HabboWebTools.openWebPage(_loc1_,"habboMain");
         }
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_6415.textColor = 12247545;
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_6415.textColor = 16777215;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2433 = "_-f1n"
 * @identifier _SafeCls_3606 = "_-U1j"
 * @identifier _SafeCls_3812 = "_-Qf"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_4683 = "_-61a"
 * @identifier _SafeStr_5217 = "_-Wl"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5608 = "_-ox"
 * @identifier _SafeStr_6161 = "_-7n"
 * @identifier _SafeStr_6178 = "_-82z"
 * @identifier _SafeStr_6415 = "_-p"
 * @identifier _SafeStr_7155 = "_-02d"
 * @identifier _SafeStr_7369 = "_-70"
 * @identifier _SafeStr_9774 = "_-8B"
 * @identifier _SafeStr_10808 = "_-O2U"
 */
