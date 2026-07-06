package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.IOutfit;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   
   public class WardrobeSlot implements IOutfit, _SafeCls_67
   {
      
      private var _SafeStr_4593:HabboAvatarEditor;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_7700:Boolean;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_5302:_SafeCls_2133;
      
      private var _SafeStr_8125:int;
      
      private var _SafeStr_5769:Boolean;
      
      public function WardrobeSlot(param1:_SafeCls_1728, param2:HabboAvatarEditor, param3:int, param4:Boolean, param5:String = null, param6:String = null)
      {
         super();
         _SafeStr_4593 = param2;
         _SafeStr_8125 = param3;
         createView(param1);
         update(param5,param6,param4);
      }
      
      public function get id() : int
      {
         return _SafeStr_8125;
      }
      
      public function update(param1:String, param2:String, param3:Boolean) : void
      {
         switch(param2)
         {
            case "M":
            case "m":
            case "M":
               param2 = "M";
               break;
            case "F":
            case "f":
            case "F":
               param2 = "F";
         }
         _SafeStr_5551 = param1;
         _SafeStr_4645 = param2;
         _SafeStr_7700 = param3;
         updateView();
      }
      
      private function createView(param1:_SafeCls_1728) : void
      {
         _SafeStr_4550 = param1.clone() as _SafeCls_1828;
         _SafeStr_4550.procedure = eventHandler;
         _SafeStr_4550.visible = false;
         _SafeStr_5302 = _SafeStr_4550.findChildByName("image") as _SafeCls_2133;
      }
      
      public function dispose() : void
      {
         _SafeStr_4593 = null;
         _SafeStr_5551 = null;
         _SafeStr_4645 = null;
         _SafeStr_5302 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function updateView() : void
      {
         var _loc1_:BitmapData = null;
         var _loc5_:_SafeCls_1793 = null;
         var _loc9_:BitmapDataAsset = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:Boolean = true;
         var _loc6_:Boolean = _SafeStr_4593.manager.getBoolean("zoom.enabled");
         if(_SafeStr_5551 && _SafeStr_7700)
         {
            _loc5_ = _SafeStr_4593.manager.avatarRenderManager.createAvatarImage(figure,_loc6_ ? "h" : "sh",_SafeStr_4645,this);
            if(_loc5_)
            {
               _loc5_.setDirection("full",4);
               _loc1_ = _loc5_.getCroppedImage("full",_loc6_ ? 0.5 : 1);
               _loc5_.dispose();
            }
         }
         else
         {
            _loc9_ = _SafeStr_4593.manager.windowManager.assets.getAssetByName("avatar_editor_wardrobe_empty_slot") as BitmapDataAsset;
            if(_loc9_)
            {
               _loc1_ = _loc9_.content as BitmapData;
               _loc8_ = false;
            }
         }
         if(!_loc1_)
         {
            return;
         }
         if(_SafeStr_5302)
         {
            if(_SafeStr_5302.bitmap)
            {
               _SafeStr_5302.bitmap.dispose();
            }
            _SafeStr_5302.bitmap = new BitmapData(_SafeStr_5302.width,_SafeStr_5302.height,true,0);
            _loc3_ = (_SafeStr_5302.width - _loc1_.width) / 2;
            _loc4_ = (_SafeStr_5302.height - _loc1_.height) / 2;
            _SafeStr_5302.bitmap.draw(_loc1_,new Matrix(1,0,0,1,_loc3_,_loc4_));
         }
         if(_loc8_)
         {
            _loc1_.dispose();
         }
         var _loc7_:_SafeCls_2168 = _SafeStr_4550.findChildByName("set_button") as _SafeCls_2168;
         if(_loc7_)
         {
            _loc7_.visible = _SafeStr_7700;
         }
         var _loc2_:_SafeCls_2168 = _SafeStr_4550.findChildByName("get_button") as _SafeCls_2168;
         if(_loc2_)
         {
            _loc2_.visible = _SafeStr_7700 && _SafeStr_5551 != null;
         }
      }
      
      private function eventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!_SafeStr_4593.verifyClubLevel())
         {
            return;
         }
         switch(param2.name)
         {
            case "set_button":
               _SafeStr_5551 = _SafeStr_4593.figureData.getFigureString();
               _SafeStr_4645 = _SafeStr_4593.gender;
               _SafeStr_4593.handler.saveWardrobeOutfit(_SafeStr_8125,this);
               updateView();
               break;
            case "get_button":
            case "get_figure":
               if(_SafeStr_5551)
               {
                  _SafeStr_4593.setNftOutfit(null);
                  _SafeStr_4593.loadAvatarInEditor(_SafeStr_5551,_SafeStr_4645,_SafeStr_4593.clubMemberLevel);
               }
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         updateView();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5302 = "_-61M"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7700 = "_-p1B"
 * @identifier _SafeStr_8125 = "_-1F"
 */
