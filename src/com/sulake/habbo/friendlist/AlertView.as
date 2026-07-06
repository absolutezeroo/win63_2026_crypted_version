package com.sulake.habbo.friendlist
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class AlertView implements _SafeCls_47
   {
      
      private static var _SafeStr_6379:Dictionary = new Dictionary();
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_5328:_SafeCls_2110;
      
      private var _xmlFileName:String;
      
      private var _SafeStr_5263:String;
      
      private var _disposed:Boolean;
      
      public function AlertView(param1:HabboFriendList, param2:String, param3:String = null)
      {
         super();
         _friendList = param1;
         _xmlFileName = param2;
         _SafeStr_5263 = param3;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_2110 = _SafeCls_2110(_SafeStr_6379[_xmlFileName]);
         if(_loc1_ != null)
         {
            _loc1_.dispose();
         }
         _SafeStr_5328 = getAlert();
         if(_SafeStr_5263 != null)
         {
            _SafeStr_5328.caption = _SafeStr_5263;
         }
         setupContent(_SafeStr_5328.content);
         var _loc2_:Rectangle = Util.getLocationRelativeTo(_friendList.view.mainWindow,_SafeStr_5328.width,_SafeStr_5328.height);
         _SafeStr_5328.x = _loc2_.x;
         _SafeStr_5328.y = _loc2_.y;
         _SafeStr_6379[_xmlFileName] = _SafeStr_5328;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5328 != null)
         {
            _SafeStr_5328.destroy();
            _SafeStr_5328 = null;
         }
         _friendList = null;
      }
      
      internal function setupContent(param1:_SafeCls_1828) : void
      {
      }
      
      internal function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function getAlert() : _SafeCls_2110
      {
         var _loc1_:_SafeCls_2110 = _SafeCls_2110(_friendList.getXmlWindow(this._xmlFileName));
         var _loc2_:_SafeCls_1728 = _loc1_.findChildByTag("close");
         _loc2_.procedure = onClose;
         return _loc1_;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get friendList() : HabboFriendList
      {
         return _friendList;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_5328 = "_-z1G"
 * @identifier _SafeStr_6379 = "_-lv"
 */
