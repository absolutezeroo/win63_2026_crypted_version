package com.sulake.habbo.toolbar.memenu
{
   import _SafePkg_2102._SafeCls_2316;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MeMenuIconLoader implements _SafeCls_67
   {
      
      private static const MAX_ICON_HEIGHT:int = 50;
      
      private static const HEAD_MARGIN:int = 3;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_8205:String;
      
      private var _SafeStr_7693:BitmapData;
      
      private var _SafeStr_7866:BitmapData;
      
      private var _SafeStr_6560:_SafeCls_1924;
      
      private var _SafeStr_6633:_SafeCls_2316;
      
      public function MeMenuIconLoader(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         _SafeStr_6560 = new _SafeCls_1924(onUserObject);
         _SafeStr_6633 = new _SafeCls_2316(onUserChange);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_6560);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_6633);
         setMeMenuToolbarIcon();
      }
      
      private function setMeMenuToolbarIcon(param1:String = null) : void
      {
         var _loc3_:BitmapData = null;
         var _loc5_:BitmapData = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc8_:_SafeCls_1793 = null;
         var _loc6_:BitmapData = null;
         var _loc9_:BitmapData = null;
         var _loc2_:Rectangle = null;
         if(_toolbar.avatarRenderManager != null)
         {
            _loc7_ = param1 == null ? _toolbar.sessionDataManager.figure : param1;
            if(_loc7_ != _SafeStr_8205)
            {
               _loc4_ = _toolbar.sessionDataManager.gender;
               _loc8_ = _toolbar.avatarRenderManager.createAvatarImage(_loc7_,"h",_loc4_,this);
               if(_loc8_ != null)
               {
                  _loc8_.setDirection("full",2);
                  _loc3_ = _loc8_.getCroppedImage("full");
                  _loc5_ = _loc8_.getCroppedImage("head");
                  _loc8_.dispose();
               }
               _SafeStr_8205 = _loc7_;
               if(_SafeStr_7693 != null)
               {
                  _SafeStr_7693.dispose();
               }
               _SafeStr_7693 = _loc3_;
               if(_SafeStr_7866 != null)
               {
                  _SafeStr_7866.dispose();
               }
               _SafeStr_7866 = _loc5_;
            }
            else
            {
               _loc3_ = _SafeStr_7693;
               _loc5_ = _SafeStr_7866;
            }
         }
         if(_toolbar != null)
         {
            if(_loc3_ != null && _loc5_ != null)
            {
               if(_loc3_.height > 50)
               {
                  _loc9_ = new BitmapData(_loc3_.width,50,true,0);
                  _loc2_ = _loc9_.rect.clone();
                  if(_loc5_.height > 50 - 3)
                  {
                     _loc2_.offset(0,_loc5_.height - 50 + 3);
                  }
                  _loc9_.copyPixels(_loc3_,_loc2_,new Point(0,0));
                  _loc6_ = _loc9_;
               }
               else
               {
                  _loc6_ = _loc3_.clone();
               }
            }
            _toolbar.setIconBitmap("HTIE_ICON_MEMENU",_loc6_);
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
      
      private function onUserChange(param1:_SafeCls_2316) : void
      {
         if(param1.id == -1)
         {
            setMeMenuToolbarIcon(param1.figure);
         }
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
         if(_SafeStr_6633 != null)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_6633);
            _SafeStr_6633 = null;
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
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_2316 = "_-92"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_6560 = "_-gb"
 * @identifier _SafeStr_6633 = "_-jA"
 * @identifier _SafeStr_7693 = "_-Y1t"
 * @identifier _SafeStr_7866 = "_-gJ"
 * @identifier _SafeStr_8205 = "_-K1F"
 */
