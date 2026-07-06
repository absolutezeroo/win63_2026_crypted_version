package com.sulake.habbo.window.widgets
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SeparatorWidget implements ISeparatorWidget
   {
      
      public static const TYPE:String = "separator";
      
      private static const VERTICAL_KEY:String = "separator:vertical";
      
      private static const BORDER_IMAGE_HORIZONTAL:String = "illumina_light_separator_horizontal";
      
      private static const BORDER_IMAGE_VERTICAL:String = "illumina_light_separator_vertical";
      
      private static const VERTICAL_DEFAULT:PropertyStruct = new PropertyStruct("separator:vertical",false,"Boolean");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_4644:_SafeCls_2133;
      
      private var _SafeStr_4914:BitmapData;
      
      private var _children:_SafeCls_1828;
      
      private var _SafeStr_6276:Boolean = Boolean(VERTICAL_DEFAULT.value);
      
      public function SeparatorWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("separator_xml").content as XML) as _SafeCls_1828;
         _SafeStr_4644 = _SafeStr_4667.getChildByName("canvas") as _SafeCls_2133;
         _children = _SafeStr_4667.getChildByName("children") as _SafeCls_1828;
         _SafeStr_4644.addEventListener("WE_RESIZE",onChange);
         _SafeStr_4644.addEventListener("WE_RESIZED",onChange);
         _children.addEventListener("WE_CHILD_ADDED",onChange);
         _children.addEventListener("WE_CHILD_REMOVED",onChange);
         _children.addEventListener("WE_CHILD_RELOCATED",onChange);
         _children.addEventListener("WE_CHILD_RESIZED",onChange);
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      private function onChange(param1:_SafeCls_1884) : void
      {
         refresh();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4914 != null)
            {
               _SafeStr_4914.dispose();
               _SafeStr_4914 = null;
            }
            if(_SafeStr_4644 != null)
            {
               _SafeStr_4644.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_4644.removeEventListener("WE_RESIZED",onChange);
               _SafeStr_4644 = null;
            }
            if(_children != null)
            {
               _children.removeEventListener("WE_CHILD_ADDED",onChange);
               _children.removeEventListener("WE_CHILD_REMOVED",onChange);
               _children.removeEventListener("WE_CHILD_RELOCATED",onChange);
               _children.removeEventListener("WE_CHILD_RESIZED",onChange);
               _children = null;
            }
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return _children.iterator;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(VERTICAL_DEFAULT.withValue(_SafeStr_6276));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            var _loc3_:String = _loc2_.key;
            if("separator:vertical" === _loc3_)
            {
               vertical = Boolean(_loc2_.value);
            }
         }
      }
      
      public function get vertical() : Boolean
      {
         return _SafeStr_6276;
      }
      
      public function set vertical(param1:Boolean) : void
      {
         _SafeStr_6276 = param1;
         refresh();
      }
      
      private function refresh() : void
      {
         var _loc1_:BitmapData = null;
         var _loc4_:Point = null;
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4914 == null || _SafeStr_4914.width != _SafeStr_4644.width || _SafeStr_4914.height != _SafeStr_4644.height)
         {
            if(_SafeStr_4914 != null)
            {
               _SafeStr_4914.dispose();
            }
            _SafeStr_4914 = new BitmapData(Math.max(1,_SafeStr_4644.width),Math.max(1,_SafeStr_4644.height),true,0);
            _SafeStr_4644.bitmap = _SafeStr_4914;
         }
         _SafeStr_4914.lock();
         _SafeStr_4914.fillRect(new Rectangle(0,0,_SafeStr_4644.width,_SafeStr_4644.height),0);
         var _loc3_:BitmapDataAsset = _windowManager.assets.getAssetByName(_SafeStr_6276 ? "illumina_light_separator_vertical" : "illumina_light_separator_horizontal") as BitmapDataAsset;
         if(_loc3_ != null)
         {
            _loc1_ = _loc3_.content as BitmapData;
            if(_SafeStr_6276)
            {
               _loc4_ = new Point(_SafeStr_4644.width / 2 - 1,0);
               while(_loc4_.y < _SafeStr_4644.height)
               {
                  _SafeStr_4914.copyPixels(_loc1_,_loc3_.rectangle,_loc4_);
                  _loc4_.y += _loc3_.rectangle.height;
               }
            }
            else
            {
               _loc4_ = new Point(0,_SafeStr_4644.height / 2 - 1);
               while(_loc4_.x < _SafeStr_4644.width)
               {
                  _SafeStr_4914.copyPixels(_loc1_,_loc3_.rectangle,_loc4_);
                  _loc4_.x += _loc3_.rectangle.width;
               }
            }
         }
         for each(var _loc2_ in _children.iterator)
         {
            if(_loc2_.visible)
            {
               _SafeStr_4914.fillRect(_loc2_.rectangle,0);
            }
         }
         _SafeStr_4914.unlock();
         _SafeStr_4644.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4644 = "_-G1K"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4914 = "_-81h"
 * @identifier _SafeStr_6276 = "_-A1d"
 */
