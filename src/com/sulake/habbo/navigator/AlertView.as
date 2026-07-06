package com.sulake.habbo.navigator
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class AlertView implements _SafeCls_47
   {
      
      private static var _SafeStr_6379:Dictionary = new Dictionary();
      
      private var _navigator:_SafeCls_94;
      
      protected var _SafeStr_5089:_SafeCls_2110;
      
      protected var _xmlFileName:String;
      
      protected var _SafeStr_5263:String;
      
      protected var _disposed:Boolean;
      
      public function AlertView(param1:_SafeCls_94, param2:String, param3:String = null)
      {
         super();
         _navigator = param1;
         _xmlFileName = param2;
         _SafeStr_5263 = param3;
      }
      
      public static function findAlertView(param1:_SafeCls_1728) : AlertView
      {
         if(_SafeStr_6379 != null)
         {
            for each(var _loc2_ in _SafeStr_6379)
            {
               if(_loc2_._SafeStr_5089 == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function show() : void
      {
         var _loc2_:AlertView = _SafeStr_6379[_xmlFileName] as AlertView;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
         }
         _SafeStr_5089 = getAlertWindow();
         if(_SafeStr_5263 != null)
         {
            _SafeStr_5089.caption = _SafeStr_5263;
         }
         setupAlertWindow(_SafeStr_5089);
         var _loc1_:Rectangle = Util.getLocationRelativeTo(_SafeStr_5089.desktop,_SafeStr_5089.width,_SafeStr_5089.height);
         _SafeStr_5089.x = _loc1_.x;
         _SafeStr_5089.y = _loc1_.y;
         _SafeStr_6379[_xmlFileName] = this;
         _SafeStr_5089.activate();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6379[_xmlFileName] == this)
         {
            _SafeStr_6379[_xmlFileName] = null;
         }
         _disposed = true;
         if(_SafeStr_5089 != null)
         {
            _SafeStr_5089.destroy();
            _SafeStr_5089 = null;
         }
         _navigator = null;
      }
      
      internal function setupAlertWindow(param1:_SafeCls_2110) : void
      {
      }
      
      internal function onClose(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function getAlertWindow() : _SafeCls_2110
      {
         var _loc2_:_SafeCls_2110 = _navigator.getXmlWindow(this._xmlFileName,2) as _SafeCls_2110;
         var _loc1_:_SafeCls_1728 = _loc2_.findChildByTag("close");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onClose);
         }
         return _loc2_;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get navigator() : _SafeCls_94
      {
         return _navigator;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_5089 = "_-D1W"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_6379 = "_-lv"
 */
