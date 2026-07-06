package com.sulake.core.window.utils
{
   import flash.display.DisplayObject;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   import flash.utils.Dictionary;
   
   public class MouseCursorControl
   {
      
      private static var _SafeStr_4778:uint = 0;
      
      private static var _SafeStr_4901:Stage;
      
      private static var _SafeStr_5208:Boolean = true;
      
      private static var _disposed:Boolean = false;
      
      private static var _SafeStr_7934:Boolean = true;
      
      private static var _SafeStr_4878:DisplayObject;
      
      private static var _SafeStr_8531:Dictionary = new Dictionary();
      
      public function MouseCursorControl(param1:DisplayObject)
      {
         super();
         _SafeStr_4901 = param1.stage;
      }
      
      public static function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4878)
            {
               _SafeStr_4901.removeChild(_SafeStr_4878);
               _SafeStr_4901.removeEventListener("mouseLeave",onStageMouseLeave);
               _SafeStr_4901.removeEventListener("mouseMove",onStageMouseMove);
               _SafeStr_4901.removeEventListener("mouseOver",onStageMouseMove);
               _SafeStr_4901.removeEventListener("mouseOut",onStageMouseMove);
            }
            _disposed = true;
         }
      }
      
      public static function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public static function get type() : uint
      {
         return _SafeStr_4778;
      }
      
      public static function set type(param1:uint) : void
      {
         if(_SafeStr_4778 != param1)
         {
            _SafeStr_4778 = param1;
            _SafeStr_7934 = true;
         }
      }
      
      public static function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public static function set visible(param1:Boolean) : void
      {
         _SafeStr_5208 = param1;
         if(_SafeStr_5208)
         {
            if(_SafeStr_4878)
            {
               _SafeStr_4878.visible = true;
            }
            else
            {
               Mouse.show();
            }
         }
         else if(_SafeStr_4878)
         {
            _SafeStr_4878.visible = false;
         }
         else
         {
            Mouse.hide();
         }
      }
      
      public static function change() : void
      {
         var _loc1_:DisplayObject = null;
         if(_SafeStr_7934)
         {
            _loc1_ = _SafeStr_8531[_SafeStr_4778];
            if(_loc1_)
            {
               if(_SafeStr_4878)
               {
                  _SafeStr_4901.removeChild(_SafeStr_4878);
               }
               else
               {
                  _SafeStr_4901.addEventListener("mouseLeave",onStageMouseLeave);
                  _SafeStr_4901.addEventListener("mouseMove",onStageMouseMove);
                  _SafeStr_4901.addEventListener("mouseOver",onStageMouseMove);
                  _SafeStr_4901.addEventListener("mouseOut",onStageMouseMove);
                  Mouse.hide();
               }
               _SafeStr_4878 = _loc1_;
               _SafeStr_4901.addChild(_SafeStr_4878);
            }
            else
            {
               if(_SafeStr_4878)
               {
                  _SafeStr_4901.removeChild(_SafeStr_4878);
                  _SafeStr_4901.removeEventListener("mouseLeave",onStageMouseLeave);
                  _SafeStr_4901.removeEventListener("mouseMove",onStageMouseMove);
                  _SafeStr_4901.removeEventListener("mouseOver",onStageMouseMove);
                  _SafeStr_4901.removeEventListener("mouseOut",onStageMouseMove);
                  _SafeStr_4878 = null;
                  Mouse.show();
               }
               switch(_SafeStr_4778)
               {
                  case 0:
                  case 1:
                     Mouse.cursor = "auto";
                     break;
                  case 2:
                     Mouse.cursor = "button";
                     break;
                  case 5:
                  case 6:
                  case 7:
                  case 8:
                     Mouse.cursor = "hand";
                     break;
                  case 14:
                     Mouse.cursor = "ibeam";
                     break;
                  case 4294967294:
                     Mouse.cursor = "auto";
                     Mouse.hide();
               }
            }
            _SafeStr_7934 = false;
         }
      }
      
      public static function defineCustomCursorType(param1:uint, param2:DisplayObject) : void
      {
         _SafeStr_8531[param1] = param2;
      }
      
      private static function onStageMouseMove(param1:MouseEvent) : void
      {
         if(_SafeStr_4878)
         {
            _SafeStr_4878.x = param1.stageX - 2;
            _SafeStr_4878.y = param1.stageY;
            if(_SafeStr_4778 == 0)
            {
               _SafeStr_5208 = false;
               Mouse.show();
            }
            else
            {
               _SafeStr_5208 = true;
               Mouse.hide();
            }
         }
      }
      
      private static function onStageMouseLeave(param1:Event) : void
      {
         if(_SafeStr_4878 && _SafeStr_4778 != 0)
         {
            Mouse.hide();
            _SafeStr_5208 = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4878 = "_-D2g"
 * @identifier _SafeStr_4901 = "_-L1T"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_7934 = "_-JF"
 * @identifier _SafeStr_8531 = "_-k1V"
 */
