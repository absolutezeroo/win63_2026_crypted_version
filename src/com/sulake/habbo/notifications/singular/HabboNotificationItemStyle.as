package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.display.BitmapData;
   
   public class HabboNotificationItemStyle
   {
      
      private var _icon:BitmapData;
      
      private var _SafeStr_8057:Boolean;
      
      private var _SafeStr_10156:String;
      
      private var _SafeStr_7625:String;
      
      private var _iconAssetUri:String;
      
      private var _customLayout:String;
      
      private var _SafeStr_9574:String;
      
      private var _SafeStr_9357:Object;
      
      private var _styleName:String;
      
      public function HabboNotificationItemStyle(param1:_SafeCls_481, param2:BitmapData, param3:String, param4:Boolean, param5:String, param6:Object, param7:String)
      {
         super();
         _iconAssetUri = param3;
         if(param1 != null && param3 == null)
         {
            _icon = param1["icon"];
            _SafeStr_7625 = param1["internallink"];
            _customLayout = param1["customlayout"];
            _SafeStr_9574 = param1["customview"];
         }
         if(param2 != null)
         {
            _icon = param2;
            _SafeStr_8057 = param4;
         }
         else
         {
            _SafeStr_8057 = false;
         }
         _SafeStr_10156 = param5;
         _SafeStr_9357 = param6;
         _styleName = param7;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8057 && _icon != null)
         {
            _icon.dispose();
            _icon = null;
         }
      }
      
      public function get icon() : BitmapData
      {
         return _icon;
      }
      
      public function get internalLink() : String
      {
         return _SafeStr_7625;
      }
      
      public function set internalLink(param1:String) : void
      {
         _SafeStr_7625 = param1;
      }
      
      public function get iconSrc() : String
      {
         return _SafeStr_10156;
      }
      
      public function get iconAssetUri() : String
      {
         return _iconAssetUri;
      }
      
      public function get customLayout() : String
      {
         return _customLayout;
      }
      
      public function get customView() : String
      {
         return _SafeStr_9574;
      }
      
      public function get extraData() : Object
      {
         return _SafeStr_9357;
      }
      
      public function get styleName() : String
      {
         return _styleName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_7625 = "_-6j"
 * @identifier _SafeStr_8057 = "_-x1y"
 * @identifier _SafeStr_9357 = "_-5A"
 * @identifier _SafeStr_9574 = "_-KH"
 * @identifier _SafeStr_10156 = "_-n1t"
 */
