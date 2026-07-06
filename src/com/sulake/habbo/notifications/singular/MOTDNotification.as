package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class MOTDNotification
   {
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_4683:_SafeCls_85;
      
      private var _messages:Array;
      
      private const LIST_ITEM_HEIGHT_MARGIN:int = 20;
      
      public function MOTDNotification(param1:Array, param2:_SafeCls_76, param3:_SafeCls_63)
      {
         var _loc9_:* = null;
         var _loc8_:_SafeCls_1828 = null;
         var _loc7_:ITextWindow = null;
         super();
         if(!param3 || !param2)
         {
            return;
         }
         _messages = param1;
         var _loc6_:XmlAsset = param2.getAssetByName("motd_notification_xml") as XmlAsset;
         if(_loc6_ == null)
         {
            return;
         }
         _window = param3.buildFromXML(_loc6_.content as XML) as _SafeCls_2110;
         if(_window == null)
         {
            return;
         }
         _window.procedure = eventHandler;
         _window.center();
         var _loc5_:XmlAsset = param2.getAssetByName("motd_notification_item_xml") as XmlAsset;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = param3.buildFromXML(_loc5_.content as XML) as _SafeCls_1828;
         var _loc10_:IItemListWindow = _window.findChildByName("message_list") as IItemListWindow;
         for each(_loc9_ in _messages)
         {
            _loc8_ = _loc4_.clone() as _SafeCls_1828;
            _loc7_ = _loc8_.findChildByName("message_text") as ITextWindow;
            _loc7_.text = _loc9_;
            _loc8_.height = _loc7_.textHeight + 20;
            _loc10_.addListItem(_loc8_);
         }
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4683 = null;
      }
      
      private function eventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "close":
            case "header_button_close":
               dispose();
               return;
            default:
               return;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4683 = "_-61a"
 */
