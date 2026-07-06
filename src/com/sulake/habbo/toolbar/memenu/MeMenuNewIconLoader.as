package com.sulake.habbo.toolbar.memenu
{
   import _SafePkg_1759._SafeCls_1758;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import flash.display.BitmapData;
   
   public class MeMenuNewIconLoader implements _SafeCls_67
   {
      
      private static const MAX_ICON_HEIGHT:int = 50;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_8205:String;
      
      private var _SafeStr_7693:BitmapData;
      
      private var _SafeStr_6560:_SafeCls_1924;
      
      private var _SafeStr_6511:_SafeCls_1758;
      
      public function MeMenuNewIconLoader(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         _SafeStr_6560 = new _SafeCls_1924(onUserObject);
         _SafeStr_6511 = new _SafeCls_1758(onFigureUpdate);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_6560);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_6511);
         setMeMenuToolbarIcon();
      }
      
      private function setMeMenuToolbarIcon(param1:String = null) : void
      {
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc6_:_SafeCls_1793 = null;
         var _loc4_:BitmapData = null;
         if(_toolbar.avatarRenderManager != null)
         {
            _loc5_ = param1 == null ? _toolbar.sessionDataManager.figure : param1;
            if(_loc5_ != _SafeStr_8205)
            {
               _loc3_ = _toolbar.sessionDataManager.gender;
               _loc6_ = _toolbar.avatarRenderManager.createAvatarImage(_loc5_,"h",_loc3_,this);
               if(_loc6_ != null && !_loc6_.isPlaceholder())
               {
                  _loc4_ = HabboFaceFocuser.focusUserFace(_loc6_,"full",3,1);
                  _loc6_.dispose();
               }
               _SafeStr_8205 = _loc5_;
               if(_SafeStr_7693 != null)
               {
                  _SafeStr_7693.dispose();
               }
               _SafeStr_7693 = _loc4_;
            }
            else
            {
               _loc4_ = _SafeStr_7693;
            }
         }
         if(_toolbar != null)
         {
            if(_loc4_ != null)
            {
               _loc4_ = HabboFaceFocuser.cutCircleFromBitmap(_loc4_,20);
            }
            _toolbar.setIconBitmap("HTIE_ICON_MEMENU",_loc4_);
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         _SafeStr_8205 = "";
         setMeMenuToolbarIcon();
      }
      
      private function onUserObject(param1:_SafeCls_1924) : void
      {
         setMeMenuToolbarIcon(param1.getParser().figure);
      }
      
      private function onFigureUpdate(param1:_SafeCls_1758) : void
      {
         if(disposed)
         {
            return;
         }
         setMeMenuToolbarIcon(param1.figure);
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6560 != null)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_6560);
            _SafeStr_6560 = null;
         }
         if(_SafeStr_6511 != null)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_6511);
            _SafeStr_6511 = null;
         }
         _toolbar = null;
      }
      
      public function get disposed() : Boolean
      {
         return _toolbar == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1758 = "_-V2B"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafeStr_6511 = "_-C17"
 * @identifier _SafeStr_6560 = "_-gb"
 * @identifier _SafeStr_7693 = "_-Y1t"
 * @identifier _SafeStr_8205 = "_-K1F"
 */
