package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_2740._SafeCls_4409;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.utils._SafeCls_2916;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class TalentProgressMeter implements _SafeCls_47
   {
      
      private const ACHIEVED_DIVIDER:String = "talent_achieved_div";
      
      private const UNACHIEVED_DIVIDER:String = "talent_unachieved_div";
      
      private const DIVIDER_WINDOW_PREFIX:String = "progress_divider_level_";
      
      private const AVATAR_GLOW_RADIUS:int = 10;
      
      private var _disposed:Boolean = false;
      
      private var _habboTalent:HabboTalent;
      
      private var _SafeStr_4593:TalentTrackController;
      
      private var _talentTrack:_SafeCls_4409;
      
      private var _SafeStr_4976:_SafeCls_1828;
      
      private var _divider:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5030:_SafeCls_2270;
      
      private var _SafeStr_7869:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7900:IStaticBitmapWrapperWindow;
      
      public function TalentProgressMeter(param1:HabboTalent, param2:TalentTrackController)
      {
         super();
         _habboTalent = param1;
         _SafeStr_4593 = param2;
         _talentTrack = _SafeStr_4593.talentTrack;
         createMeter();
      }
      
      public function get width() : int
      {
         return _SafeStr_4593.window.width;
      }
      
      public function get progressPerLevelWidth() : int
      {
         return int(Math.floor(_SafeCls_2916.lerp(_talentTrack.progressPerLevel,0,width)));
      }
      
      private function createMeter() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IStaticBitmapWrapperWindow = null;
         _SafeStr_4976 = _SafeCls_1828(_SafeStr_4593.window.findChildByName("progress_container"));
         _divider = IStaticBitmapWrapperWindow(_SafeStr_4976.removeChild(_SafeStr_4976.findChildByName("progress_level_divider")));
         _SafeStr_7869 = IStaticBitmapWrapperWindow(_SafeStr_4976.findChildByName("achieved_mid"));
         _SafeStr_7900 = IStaticBitmapWrapperWindow(_SafeStr_4976.findChildByName("unachieved_mid"));
         _loc2_ = 1;
         while(_loc2_ < _talentTrack.levels.length)
         {
            _loc1_ = IStaticBitmapWrapperWindow(_divider.clone());
            _loc1_.name = "progress_divider_level_" + _loc2_;
            _SafeStr_4976.addChild(_loc1_);
            _loc2_++;
         }
         _SafeStr_5030 = _SafeCls_2270(_SafeStr_4976.findChildByName("progress_needle"));
         _SafeCls_2592(_SafeStr_5030.widget).figure = _habboTalent.sessionManager.figure;
         _SafeStr_4976.setChildIndex(_SafeStr_5030,_SafeStr_4976.numChildren - 1);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_divider)
            {
               _divider.dispose();
               _divider = null;
            }
            _SafeStr_7869 = null;
            _SafeStr_7900 = null;
            _SafeStr_5030 = null;
            _SafeStr_4976 = null;
            _talentTrack = null;
            _SafeStr_4593 = null;
            _habboTalent = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function resize() : void
      {
         var _loc5_:int = 0;
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc1_:int = Math.floor(_SafeCls_2916.lerp(_talentTrack.totalProgress,0,width));
         _SafeStr_4976.width = width;
         _SafeStr_7900.width = width;
         _SafeStr_7869.width = _loc1_;
         _SafeStr_5030.x = _SafeCls_2916.clamp(_loc1_ - int(_SafeStr_5030.width / 2),0,width - _SafeStr_5030.width);
         var _loc2_:_SafeCls_1728 = _SafeStr_4976.findChildByName("avatar_glow");
         _loc2_.x = _SafeStr_5030.x - 10;
         _loc2_.y = _SafeStr_5030.y - 10;
         _loc2_.width = _SafeStr_5030.width + 2 * 10;
         _loc2_.height = _SafeStr_5030.height + 2 * 10;
         var _loc3_:_SafeCls_1728 = _SafeStr_4976.findChildByName("progress_balloon");
         _loc3_.x = _SafeStr_5030.x + Math.floor(_SafeStr_5030.width / 2) - Math.floor(_loc3_.width / 2) + 5;
         _loc5_ = 1;
         while(_loc5_ < _talentTrack.levels.length)
         {
            _loc4_ = IStaticBitmapWrapperWindow(_SafeStr_4976.findChildByName("progress_divider_level_" + _loc5_));
            _loc4_.x = _loc5_ * progressPerLevelWidth;
            if(_loc4_.x < _loc1_)
            {
               _loc4_.assetUri = "talent_achieved_div";
            }
            else
            {
               _loc4_.assetUri = "talent_unachieved_div";
            }
            _loc4_.visible = true;
            _loc5_++;
         }
         _SafeStr_4976.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeCls_4409 = "_-X1"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4976 = "_-e1y"
 * @identifier _SafeStr_5030 = "_-322"
 * @identifier _SafeStr_7869 = "_-M1b"
 * @identifier _SafeStr_7900 = "_-92U"
 */
