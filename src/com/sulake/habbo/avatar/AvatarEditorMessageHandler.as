package com.sulake.habbo.avatar
{
   import _SafePkg_1869._SafeCls_3035;
   import _SafePkg_2781._SafeCls_2780;
   import _SafePkg_2781._SafeCls_3280;
   import _SafePkg_2781._SafeCls_3569;
   import _SafePkg_1759._SafeCls_3600;
   import _SafePkg_1759._SafeCls_2167;
   import _SafePkg_1759._SafeCls_3703;
   import _SafePkg_2475._SafeCls_2624;
   import _SafePkg_2475._SafeCls_3453;
   import _SafePkg_2475._SafeCls_3136;
   import _SafePkg_2475._SafeCls_3414;
   import _SafePkg_2590._SafeCls_2589;
   import _SafePkg_1708._SafeCls_2301;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.avatar.view.AvatarEditorNameChangeView;
   import com.sulake.habbo.communication._SafeCls_73;
   
   public class AvatarEditorMessageHandler
   {
      
      private var _communication:_SafeCls_73;
      
      private var _SafeStr_4593:HabboAvatarEditorManager;
      
      public function AvatarEditorMessageHandler(param1:HabboAvatarEditorManager, param2:_SafeCls_73)
      {
         super();
         _SafeStr_4593 = param1;
         _communication = param2;
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2589(onRoomAvatarEffects));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_3453(onAvatarEffectAdded));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2301(onUserRights));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_3703(onWardrobe));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_3136(onAvatarEffectSelected));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_3414(onAvatarEffectExpired));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_3600(onCheckUserNameResult));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2624(onAvatarEffectActivated));
      }
      
      public function dispose() : void
      {
         _communication = null;
         _SafeStr_4593 = null;
      }
      
      public function saveWardrobeOutfit(param1:int, param2:IOutfit) : void
      {
         if(_communication == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2780 = new _SafeCls_2780(param1,param2.figure,param2.gender);
         _communication.connection.send(_loc3_);
         _loc3_.dispose();
         _loc3_ = null;
      }
      
      public function checkName(param1:String) : void
      {
         if(_communication == null)
         {
            return;
         }
         _communication.connection.send(new _SafeCls_3569(param1));
      }
      
      private function onCheckUserNameResult(param1:_SafeCls_3600) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc3_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:AvatarEditorNameChangeView = _loc3_.view.avatarEditorNameChangeView;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3035 = param1.getParser();
         if(_loc4_.resultCode == _SafeCls_2167._SafeStr_6694)
         {
            _loc2_.checkedName = _loc4_.name;
         }
         else
         {
            _loc2_.setNameNotAvailableView(_loc4_.resultCode,_loc4_.name,_loc4_.nameSuggestions);
         }
      }
      
      public function getWardrobe() : void
      {
         if(_communication == null)
         {
            return;
         }
         var _loc1_:_SafeCls_3280 = new _SafeCls_3280();
         _communication.connection.send(_loc1_);
         _loc1_.dispose();
         _loc1_ = null;
      }
      
      private function onWardrobe(param1:_SafeCls_3703) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_)
         {
            _loc2_.wardrobe.updateSlots(param1.state,param1.outfits);
         }
      }
      
      private function onUserRights(param1:_SafeCls_2301) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_)
         {
            _loc2_.clubMemberLevel = param1.clubLevel != 0 ? 2 : 0;
            _loc2_.update();
         }
      }
      
      private function onAvatarEffectAdded(param1:IMessageEvent) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_)
         {
            _loc2_.effects.reset();
         }
      }
      
      private function onAvatarEffectActivated(param1:_SafeCls_2624) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_)
         {
            _loc2_.effects.reset();
            _loc2_.figureData.avatarEffectType = param1.getParser().type;
            _loc2_.figureData.updateView();
         }
      }
      
      private function onAvatarEffectExpired(param1:_SafeCls_3414) : void
      {
         var _loc3_:int = 0;
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_)
         {
            _loc2_.effects.reset();
            _loc3_ = param1.getParser().type;
            if(_loc2_.figureData.avatarEffectType == _loc3_)
            {
               _loc2_.figureData.avatarEffectType = -1;
               _loc2_.figureData.updateView();
            }
         }
      }
      
      private function onRoomAvatarEffects(param1:_SafeCls_2589) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_ && _SafeStr_4593.roomDesktop != null && param1.getParser().userId == _SafeStr_4593.roomDesktop.roomSession.ownUserRoomId)
         {
            _loc2_.figureData.avatarEffectType = param1.getParser().effectId;
            _loc2_.figureData.updateView();
         }
      }
      
      private function onAvatarEffectSelected(param1:_SafeCls_3414) : void
      {
         if(param1 == null || !_SafeStr_4593)
         {
            return;
         }
         var _loc2_:HabboAvatarEditor = _SafeStr_4593.getEditor(0);
         if(_loc2_)
         {
            _loc2_.figureData.avatarEffectType = param1.getParser().type;
            _loc2_.figureData.updateView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_2167 = "_-R2Q"
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafeCls_2589 = "_-Hz"
 * @identifier _SafeCls_2624 = "_-Rm"
 * @identifier _SafeCls_2780 = "_-K2B"
 * @identifier _SafeCls_3035 = "_-H1K"
 * @identifier _SafeCls_3136 = "_-U14"
 * @identifier _SafeCls_3280 = "_-X15"
 * @identifier _SafeCls_3414 = "_-Yd"
 * @identifier _SafeCls_3453 = "_-T9"
 * @identifier _SafeCls_3569 = "_-h1P"
 * @identifier _SafeCls_3600 = "_-K2s"
 * @identifier _SafeCls_3703 = "_-YX"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafePkg_2475 = "_-i16"
 * @identifier _SafePkg_2590 = "_-l1O"
 * @identifier _SafePkg_2781 = "_-I13"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6694 = "_-J1p"
 */
