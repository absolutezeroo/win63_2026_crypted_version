package com.sulake.habbo.friendlist
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Point;
   
   public class RelationshipStatusSelector implements _SafeCls_47
   {
      
      private var _friendList:HabboFriendList;
      
      private var _window:_SafeCls_2254;
      
      private var _SafeStr_7252:int;
      
      private var _disposed:Boolean = false;
      
      public function RelationshipStatusSelector(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            destroyWindow();
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function appearAt(param1:_SafeCls_1728, param2:_SafeCls_1728) : void
      {
         var _loc3_:Point = new Point();
         param1.getGlobalPosition(_loc3_);
         _window.x = _loc3_.x;
         _window.y = _loc3_.y;
         _window.visible = true;
         _window.activate();
      }
      
      public function disappear() : void
      {
         _window.visible = false;
      }
      
      public function set friendId(param1:int) : void
      {
         _SafeStr_7252 = param1;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_2254(_friendList.windowManager.buildFromXML(XML(_friendList.assets.getAssetByName("relationship_chooser_xml").content)));
         _window.procedure = onWindowEvent;
         _window.visible = false;
      }
      
      private function destroyWindow() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "item_none":
                  _friendList.setRelationshipStatus(_SafeStr_7252,0);
                  break;
               case "item_heart":
                  _friendList.setRelationshipStatus(_SafeStr_7252,1);
                  break;
               case "item_smile":
                  _friendList.setRelationshipStatus(_SafeStr_7252,2);
                  break;
               case "item_bobba":
                  _friendList.setRelationshipStatus(_SafeStr_7252,3);
            }
            _window.visible = false;
         }
         if(param1.type == "WE_UNFOCUSED")
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_7252 = "_-qx"
 */
