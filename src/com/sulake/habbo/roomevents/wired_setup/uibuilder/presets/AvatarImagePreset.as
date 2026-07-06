package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class AvatarImagePreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _avatarWidget:_SafeCls_2592;
      
      public function AvatarImagePreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("avatar_image_view") as _SafeCls_1828;
         var _loc4_:_SafeCls_2270 = _container.findChildByName("avatar_image") as _SafeCls_2270;
         if(_loc4_ != null)
         {
            _avatarWidget = _loc4_.widget as _SafeCls_2592;
         }
      }
      
      public function set figure(param1:String) : void
      {
         if(_avatarWidget != null)
         {
            _avatarWidget.figure = param1;
         }
      }
      
      public function get figure() : String
      {
         return _avatarWidget?.figure;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return true;
      }
      
      override public function get staticWidth() : int
      {
         return _container.width;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _avatarWidget = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 */
