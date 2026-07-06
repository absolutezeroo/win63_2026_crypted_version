package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class HoverBitmapWidget implements _SafeCls_3570
   {
      
      public static const TYPE:String = "hover_bitmap";
      
      private static const _SafeStr_10849:String = "hover_bitmap:hover_asset";
      
      private static const NORMAL_ASSET_KEY:String = "hover_bitmap:normal_asset";
      
      private static const HOVER_ASSET_DEFAULT:PropertyStruct = new PropertyStruct("hover_bitmap:hover_asset",null,"String");
      
      private static const NORMAL_ASSET_DEFAULT:PropertyStruct = new PropertyStruct("hover_bitmap:normal_asset",null,"String");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _bitmap:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7432:String;
      
      private var _SafeStr_7396:String;
      
      private var _SafeStr_6967:Boolean = false;
      
      public function HoverBitmapWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _bitmap = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("hover_bitmap_xml").content as XML) as IStaticBitmapWrapperWindow;
         _bitmap.addEventListener("WME_OVER",onMouseOver);
         _bitmap.addEventListener("WME_OUT",onMouseOut);
         _SafeStr_4738.rootWindow = _bitmap;
         _bitmap.width = _SafeStr_4738.width;
         _bitmap.height = _SafeStr_4738.height;
         _bitmap.invalidate();
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_6967 = true;
         _bitmap.assetUri = _SafeStr_7396;
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_6967 = false;
         _bitmap.assetUri = _SafeStr_7432;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_bitmap != null)
            {
               _bitmap.dispose();
               _bitmap = null;
            }
            _SafeStr_4738.rootWindow = null;
            _SafeStr_4738 = null;
            _windowManager = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc2_:Array = [];
         if(_disposed)
         {
            return _loc2_;
         }
         _loc2_.push(NORMAL_ASSET_DEFAULT.withValue(_SafeStr_7432));
         _loc2_.push(HOVER_ASSET_DEFAULT.withValue(_SafeStr_7396));
         if(_bitmap != null)
         {
            for each(var _loc1_ in _bitmap.properties)
            {
               if(_loc1_.key != "asset_uri")
               {
                  _loc2_.push(_loc1_);
               }
            }
         }
         return _loc2_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "hover_bitmap:normal_asset":
                  normalAsset = String(_loc2_.value);
                  break;
               case "hover_bitmap:hover_asset":
                  hoverAsset = String(_loc2_.value);
            }
         }
         if(_bitmap != null)
         {
            _bitmap.properties = param1;
            _bitmap.invalidate();
         }
      }
      
      public function get normalAsset() : String
      {
         return _SafeStr_7432;
      }
      
      public function set normalAsset(param1:String) : void
      {
         _SafeStr_7432 = param1;
         if(!_SafeStr_6967)
         {
            _bitmap.assetUri = _SafeStr_7432;
         }
      }
      
      public function get hoverAsset() : String
      {
         return _SafeStr_7396;
      }
      
      public function set hoverAsset(param1:String) : void
      {
         _SafeStr_7396 = param1;
         if(_SafeStr_6967)
         {
            _bitmap.assetUri = _SafeStr_7396;
         }
      }
      
      public function get bitmapWrapper() : IStaticBitmapWrapperWindow
      {
         return _bitmap;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3570 = "_-22M"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_6967 = "_-7S"
 * @identifier _SafeStr_7396 = "_-oT"
 * @identifier _SafeStr_7432 = "_-S11"
 * @identifier _SafeStr_10849 = "_-BK"
 */
