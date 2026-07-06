package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.utils._SafeCls_2916;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.enum._SafeCls_4137;
   import flash.geom.Rectangle;
   
   public class BalloonWidget implements _SafeCls_3841
   {
      
      public static const TYPE:String = "balloon";
      
      private static const ARROW_PIVOT_KEY:String = "balloon:arrow_pivot";
      
      private static const ARROW_DISPLACEMENT_KEY:String = "balloon:arrow_displacement";
      
      private static const ARROW_ASSET_PREFIX:String = "illumina_light_balloon_arrow_";
      
      private static const ARROW_FREE_PADDING:int = 6;
      
      private static const ARROW_LENGTH:int = 6;
      
      private static const ARROW_WIDTH:int = 9;
      
      private static const ARROW_PIVOT_DEFAULT:PropertyStruct = new PropertyStruct("balloon:arrow_pivot","up, center","String",false,_SafeCls_4137.ALL);
      
      private static const ARROW_DISPLACEMENT_DEFAULT:PropertyStruct = new PropertyStruct("balloon:arrow_displacement",0,"int");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _settingProperties:Boolean = false;
      
      private var _SafeStr_5338:Boolean = false;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _SafeStr_4697:_SafeCls_1828;
      
      private var _SafeStr_6644:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6067:String = String(ARROW_PIVOT_DEFAULT.value);
      
      private var _SafeStr_6238:int = int(ARROW_DISPLACEMENT_DEFAULT.value);
      
      public function BalloonWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("balloon_xml").content as XML) as _SafeCls_1828;
         _SafeStr_6644 = _SafeStr_4667.findChildByName("bitmap") as IStaticBitmapWrapperWindow;
         _SafeStr_4697 = _SafeStr_4667.findChildByName("border") as _SafeCls_1828;
         syncFlags();
         _SafeStr_4738.addEventListener("WE_RESIZE",onChange);
         _SafeStr_4738.addEventListener("WE_RESIZED",onChange);
         _SafeStr_4697.addEventListener("WE_RESIZE",onChange);
         _SafeStr_4697.addEventListener("WE_RESIZED",onChange);
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4697 != null)
            {
               _SafeStr_4697.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_4697.removeEventListener("WE_RESIZED",onChange);
               _SafeStr_4697 = null;
            }
            _SafeStr_6644 = null;
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_4738.removeEventListener("WE_RESIZED",onChange);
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
         return _SafeStr_4697?.iterator;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(ARROW_PIVOT_DEFAULT.withValue(_SafeStr_6067));
         _loc1_.push(ARROW_DISPLACEMENT_DEFAULT.withValue(_SafeStr_6238));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         _settingProperties = true;
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "balloon:arrow_pivot":
                  arrowPivot = String(_loc2_.value);
                  break;
               case "balloon:arrow_displacement":
                  arrowDisplacement = int(_loc2_.value);
            }
         }
         _settingProperties = false;
         refresh();
      }
      
      public function get arrowPivot() : String
      {
         return _SafeStr_6067;
      }
      
      public function set arrowPivot(param1:String) : void
      {
         _SafeStr_6067 = param1;
         clearFlags();
         refresh();
         syncFlags();
         refresh();
      }
      
      public function get arrowDisplacement() : int
      {
         return _SafeStr_6238;
      }
      
      public function set arrowDisplacement(param1:int) : void
      {
         _SafeStr_6238 = param1;
         refresh();
      }
      
      private function onChange(param1:_SafeCls_1884) : void
      {
         refresh();
      }
      
      private function syncFlags() : void
      {
         if(_SafeStr_4697 != null)
         {
            _SafeStr_4697.setParamFlag(131072,_SafeStr_4738.getParamFlag(131072));
            _SafeStr_4697.setParamFlag(147456,_SafeStr_4738.getParamFlag(147456));
         }
      }
      
      private function clearFlags() : void
      {
         if(_SafeStr_4697 != null)
         {
            _SafeStr_4697.setParamFlag(131072,false);
            _SafeStr_4697.setParamFlag(147456,false);
         }
      }
      
      private function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(_settingProperties || _SafeStr_5338 || _disposed || _SafeStr_4697 == null)
         {
            return;
         }
         var _loc4_:String;
         switch(_loc4_ = _SafeCls_4137.directionFromPivot(_SafeStr_6067))
         {
            case "up":
            case "down":
               _loc1_ = int(_SafeStr_4697.width);
               _loc3_ = _SafeStr_4697.height + 6 - 1;
               break;
            case "left":
            case "right":
               _loc1_ = _SafeStr_4697.width + 6 - 1;
               _loc3_ = int(_SafeStr_4697.height);
         }
         _SafeStr_5338 = true;
         if(_SafeStr_4738.testParamFlag(147456))
         {
            _SafeStr_4667.width = _loc1_;
            _SafeStr_4667.height = _loc3_;
         }
         else if(_SafeStr_4738.testParamFlag(131072))
         {
            _SafeStr_4667.width = Math.max(_SafeStr_4738.width,_loc1_);
            _SafeStr_4667.height = Math.max(_SafeStr_4738.height,_loc3_);
         }
         else
         {
            _SafeStr_4667.width = _SafeStr_4738.width;
            _SafeStr_4667.height = _SafeStr_4738.height;
         }
         _SafeStr_4738.width = _SafeStr_4667.width;
         _SafeStr_4738.height = _SafeStr_4667.height;
         _SafeStr_5338 = false;
         _SafeStr_6644.assetUri = "illumina_light_balloon_arrow_" + _loc4_;
         switch(_loc4_)
         {
            case "up":
            case "down":
               switch(_SafeCls_4137.positionFromPivot(_SafeStr_6067))
               {
                  case "minimum":
                     _loc2_ = 6;
                     break;
                  case "middle":
                     _loc2_ = (_SafeStr_4667.width - 9) / 2;
                     break;
                  case "maximum":
                     _loc2_ = _SafeStr_4667.width - 6 - 9;
               }
               _SafeStr_5338 = true;
               _SafeStr_4697.rectangle = new Rectangle(0,_loc4_ == "up" ? 6 - 1 : 0,_SafeStr_4667.width,_SafeStr_4667.height + 1 - 6);
               _SafeStr_5338 = false;
               _SafeStr_6644.rectangle = new Rectangle(_SafeCls_2916.clamp(_loc2_ + _SafeStr_6238,6,_SafeStr_4667.width - 6),_loc4_ == "up" ? 0 : _SafeStr_4697.bottom - 1,9,6);
               break;
            case "left":
            case "right":
               switch(_SafeCls_4137.positionFromPivot(_SafeStr_6067))
               {
                  case "minimum":
                     _loc2_ = 6;
                     break;
                  case "middle":
                     _loc2_ = (_SafeStr_4667.height - 9) / 2;
                     break;
                  case "maximum":
                     _loc2_ = _SafeStr_4667.height - 6 - 9;
               }
               _SafeStr_5338 = true;
               _SafeStr_4697.rectangle = new Rectangle(_loc4_ == "left" ? 6 - 1 : 0,0,_SafeStr_4667.width + 1 - 6,_SafeStr_4667.height);
               _SafeStr_5338 = false;
               _SafeStr_6644.rectangle = new Rectangle(_loc4_ == "left" ? 0 : _SafeStr_4697.right - 1,_SafeCls_2916.clamp(_loc2_ + _SafeStr_6238,6,_SafeStr_4667.height - 6),6,9);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeCls_3841 = "_-D2b"
 * @identifier _SafeCls_4137 = "_-m1r"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4697 = "_-P1x"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_5338 = "_-H2J"
 * @identifier _SafeStr_6067 = "_-Cs"
 * @identifier _SafeStr_6238 = "_-w4"
 * @identifier _SafeStr_6644 = "_-02A"
 */
