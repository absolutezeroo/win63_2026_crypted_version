package com.sulake.habbo.notifications.feed.view.content
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications.feed.NotificationController;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.net.URLRequest;
   
   public class FeedEntity implements _SafeCls_2446
   {
      
      public static var _SafeStr_6691:_SafeCls_1828;
      
      public static var _SafeStr_8009:_SafeCls_85;
      
      public static var ASSETS:_SafeCls_76;
      
      public static var FEED_CONTROLLER:NotificationController;
      
      protected static const LIST:String = "content_list";
      
      protected static const TITLE:String = "title";
      
      protected static const MESSAGE:String = "message";
      
      protected static const TIME:String = "time";
      
      protected static const ICON:String = "icon";
      
      protected static const DECORATION:String = "decoration";
      
      protected static const ACTION_BUTTON:String = "action_button";
      
      protected static const UNIT_MINUTES:String = "minutes";
      
      protected static const UNIT_HOURS:String = "hours";
      
      protected static const _SafeStr_11222:String = "days";
      
      private static const BUTTON_HEIGHT:int = 25;
      
      private static const _SafeStr_6685:Vector.<FeedEntity> = new Vector.<FeedEntity>();
      
      protected var _window:_SafeCls_1828;
      
      protected var _disposed:Boolean = false;
      
      protected var _SafeStr_4656:Boolean = false;
      
      protected var _SafeStr_4872:int = -1;
      
      protected var _SafeStr_7552:int;
      
      protected var _iconFilePath:String;
      
      protected var _decorationFilePath:String;
      
      protected var _SafeStr_8652:String;
      
      public function FeedEntity()
      {
         super();
         _window = _SafeStr_6691.clone() as _SafeCls_1828;
      }
      
      public static function assignHandles(param1:_SafeCls_63, param2:_SafeCls_76, param3:_SafeCls_85, param4:NotificationController) : void
      {
         _SafeStr_6691 = param1.buildFromXML(param2.getAssetByName("feed_entity_xml").content as XML) as _SafeCls_1828;
         ASSETS = param2;
         _SafeStr_8009 = param3;
         FEED_CONTROLLER = param4;
      }
      
      public static function removeHandles() : void
      {
         if(_SafeStr_6691)
         {
            _SafeStr_6691.dispose();
            _SafeStr_6691 = null;
         }
         ASSETS = null;
         _SafeStr_8009 = null;
         FEED_CONTROLLER = null;
      }
      
      public static function allocate() : FeedEntity
      {
         var _loc1_:FeedEntity = _SafeStr_6685.length > 0 ? _SafeStr_6685.pop() : new FeedEntity();
         _loc1_._SafeStr_4656 = false;
         return _loc1_;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function set title(param1:String) : void
      {
         _window.findChildByName("title").caption = param1 ? param1 : "";
      }
      
      public function get title() : String
      {
         return _window ? _window.findChildByName("title").caption : null;
      }
      
      public function set message(param1:String) : void
      {
         _window.findChildByName("message").caption = param1 ? param1 : "";
      }
      
      public function get message() : String
      {
         return _window ? _window.findChildByName("message").caption : null;
      }
      
      public function setButton(param1:String, param2:String) : void
      {
         if(!_window)
         {
            return;
         }
         _SafeStr_8652 = param1;
         var _loc3_:_SafeCls_2013 = _window.findChildByName("action_button") as _SafeCls_2013;
         if(_SafeStr_8652 == null)
         {
            _loc3_.height = 0;
         }
         else
         {
            _loc3_.height = 25;
            _loc3_.caption = param2;
            _loc3_.addEventListener("WME_CLICK",onActionButton);
         }
      }
      
      public function set iconFilePath(param1:String) : void
      {
         var _loc2_:_SafeCls_1742 = null;
         if(!param1)
         {
            return;
         }
         if(param1 != _iconFilePath)
         {
            _iconFilePath = param1;
            _loc2_ = ASSETS.getAssetByName(param1);
            if(_loc2_)
            {
               icon = _loc2_.content as BitmapData;
            }
            else
            {
               loadImageUrl(param1);
            }
         }
      }
      
      public function set decorationFilePath(param1:String) : void
      {
         var _loc2_:_SafeCls_1742 = null;
         if(!param1)
         {
            return;
         }
         if(param1 != _decorationFilePath)
         {
            _decorationFilePath = param1;
            _loc2_ = ASSETS.getAssetByName(param1);
            if(_loc2_)
            {
               decoration = _loc2_.content as BitmapData;
            }
            else
            {
               loadImageUrl(param1);
            }
         }
      }
      
      public function set icon(param1:BitmapData) : void
      {
         if(disposed || !_window)
         {
            return;
         }
         var _loc2_:_SafeCls_2133 = _window.findChildByName("icon") as _SafeCls_2133;
         updateImage(_loc2_,param1);
         _iconFilePath = null;
      }
      
      public function set decoration(param1:BitmapData) : void
      {
         if(disposed || !_window)
         {
            return;
         }
         var _loc2_:_SafeCls_2133 = _window.findChildByName("decoration") as _SafeCls_2133;
         updateImage(_loc2_,param1);
         _decorationFilePath = null;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get recycled() : Boolean
      {
         return _SafeStr_4656;
      }
      
      public function set minutesElapsed(param1:int) : void
      {
         var _loc4_:ITextWindow = _window.findChildByName("time") as ITextWindow;
         if(param1 < 0)
         {
            _loc4_.height = 0;
            return;
         }
         _SafeStr_7552 = param1;
         var _loc3_:String = "minutes";
         if(_SafeStr_7552 >= 1440)
         {
            _loc3_ = "days";
            param1 /= 1440;
         }
         else if(_SafeStr_7552 >= 60)
         {
            _loc3_ = "hours";
            param1 /= 60;
         }
         var _loc2_:ILocalization = _SafeStr_8009.getLocalizationRaw("friendbar.stream." + _loc3_ + ".ago");
         _loc4_.caption = _loc2_ ? _loc2_.raw.replace("%value%",String(param1)) : "...?";
      }
      
      public function get minutesElapsed() : int
      {
         return _SafeStr_7552;
      }
      
      public function updateContainerSize() : void
      {
         if(!_window || disposed)
         {
            return;
         }
         var _loc2_:IItemListWindow = _window.findChildByName("content_list") as IItemListWindow;
         var _loc1_:_SafeCls_1728 = _loc2_.getListItemAt(_loc2_.numListItems - 1) as _SafeCls_1728;
         _loc2_.height = _loc1_ ? _loc1_.y + _loc1_.height : 0;
      }
      
      public function recycle() : void
      {
         if(!_SafeStr_4656)
         {
            if(!_disposed)
            {
               _window.parent = null;
               _SafeCls_2133(_window.findChildByName("decoration")).bitmap = null;
               _SafeCls_2133(_window.findChildByName("icon")).bitmap = null;
               (_window.findChildByName("action_button") as _SafeCls_2013).removeEventListener("WME_CLICK",onActionButton);
               _decorationFilePath = null;
               _SafeStr_4656 = true;
               _SafeStr_6685.push(this);
            }
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            if(_SafeStr_4656)
            {
               _SafeStr_6685.splice(_SafeStr_6685.indexOf(this),1);
               _SafeStr_4656 = false;
            }
            _disposed = true;
         }
      }
      
      protected function onActionButton(param1:WindowMouseEvent) : void
      {
         FEED_CONTROLLER.executeAction(_SafeStr_8652);
      }
      
      private function updateImage(param1:_SafeCls_2133, param2:BitmapData) : void
      {
         if(param2 == null)
         {
            param1.bitmap = null;
            param1.height = 0;
            return;
         }
         var _loc4_:Number = param1.x + param1.width / 2;
         var _loc3_:Number = param1.y + param1.height / 2;
         param1.bitmap = param2;
         param1.x = _loc4_ - param2.width / 2;
         param1.y = _loc3_ - param2.height / 2;
         param1.width = param2.width;
         param1.height = param2.height;
      }
      
      private function loadImageUrl(param1:String) : void
      {
         var _loc2_:AssetLoaderStruct = ASSETS.loadAssetFromFile(param1,new URLRequest(param1));
         _loc2_.addEventListener("AssetLoaderEventComplete",onImageFileLoaded);
         _loc2_.addEventListener("AssetLoaderEventError",onImageFileLoaded);
      }
      
      private function onImageFileLoaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = null;
         var _loc3_:_SafeCls_1742 = null;
         if(param1.type == "AssetLoaderEventComplete")
         {
            _loc2_ = param1.target as AssetLoaderStruct;
            if(_loc2_.assetName == _decorationFilePath)
            {
               _loc3_ = ASSETS.getAssetByName(_decorationFilePath);
               if(_loc3_)
               {
                  decoration = _loc3_.content as BitmapData;
               }
            }
            else if(_loc2_.assetName == _iconFilePath)
            {
               _loc3_ = ASSETS.getAssetByName(_iconFilePath);
               if(_loc3_)
               {
                  icon = _loc3_.content as BitmapData;
               }
            }
            updateContainerSize();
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
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2446 = "_-G2V"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6685 = "_-a1d"
 * @identifier _SafeStr_6691 = "_-N1h"
 * @identifier _SafeStr_7552 = "_-p1N"
 * @identifier _SafeStr_8009 = "_-V1g"
 * @identifier _SafeStr_8652 = "_-o5"
 * @identifier _SafeStr_11222 = "_-q1s"
 */
