package com.sulake.habbo.room.object.logic
{
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room.events.RoomObjectMoveEvent;
   import com.sulake.habbo.room.messages.RoomObjectAvatarChatUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarDirectionUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarExperienceUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarFigureUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarPetGestureUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarPostureUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarSelectedMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarSleepUpdateMessage;
   import com.sulake.habbo.room.messages.RoomObjectAvatarUpdateMessage;
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.events.RoomObjectMouseEvent;
   import com.sulake.room.events.RoomSpriteMouseEvent;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.object.IRoomObjectModelController;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import com.sulake.room.utils._SafeCls_1790;
   import flash.utils.getTimer;
   
   public class PetLogic extends MovingObjectLogic
   {
      
      private var _SafeStr_7213:int = 0;
      
      private var _SafeStr_7122:int = 0;
      
      private var _SafeStr_8357:int = 0;
      
      private var _selected:Boolean = false;
      
      private var _SafeStr_5397:Vector3d = null;
      
      private var _debugMode:Boolean = false;
      
      private var _SafeStr_8464:int = 0;
      
      private var _SafeStr_8542:int = 0;
      
      private var _headDirectionDelta:int = 0;
      
      private var _SafeStr_6754:int = 0;
      
      private var _directions:Array = [];
      
      public function PetLogic()
      {
         super();
      }
      
      override public function getEventTypes() : Array
      {
         var _loc1_:Array = ["ROE_MOUSE_CLICK","ROME_POSITION_CHANGED"];
         return getAllEventTypes(super.getEventTypes(),_loc1_);
      }
      
      override public function dispose() : void
      {
         var _loc1_:RoomObjectEvent = null;
         if(_selected && object != null)
         {
            if(eventDispatcher != null)
            {
               _loc1_ = new RoomObjectMoveEvent("ROME_OBJECT_REMOVED",object);
               eventDispatcher.dispatchEvent(_loc1_);
            }
         }
         _directions = null;
         super.dispose();
         _SafeStr_5397 = null;
      }
      
      override public function initialize(param1:XML) : void
      {
         var _loc4_:int = 0;
         var _loc6_:XML = null;
         var _loc5_:int = 0;
         super.initialize(param1);
         _directions = [];
         var _loc2_:XMLList = param1.model.directions.direction;
         var _loc3_:Array = ["id"];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length())
         {
            _loc6_ = _loc2_[_loc4_];
            if(_SafeCls_1790.checkRequiredAttributes(_loc6_,_loc3_))
            {
               _loc5_ = parseInt(_loc6_.@id);
               _directions.push(_loc5_);
            }
            _loc4_++;
         }
         _directions.sort(16);
         object.getModelController().setNumberArray("pet_allowed_directions",_directions,true);
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         var _loc7_:RoomObjectAvatarPostureUpdateMessage = null;
         var _loc2_:RoomObjectAvatarUpdateMessage = null;
         var _loc10_:RoomObjectAvatarDirectionUpdateMessage = null;
         var _loc4_:RoomObjectAvatarChatUpdateMessage = null;
         var _loc13_:RoomObjectAvatarPetGestureUpdateMessage = null;
         var _loc8_:RoomObjectAvatarSleepUpdateMessage = null;
         var _loc3_:RoomObjectAvatarSelectedMessage = null;
         var _loc5_:RoomObjectAvatarExperienceUpdateMessage = null;
         var _loc11_:RoomObjectAvatarFigureUpdateMessage = null;
         var _loc12_:String = null;
         var _loc6_:PetFigureData = null;
         if(param1 == null || object == null)
         {
            return;
         }
         var _loc9_:IRoomObjectModelController = object.getModelController();
         if(!_debugMode)
         {
            super.processUpdateMessage(param1);
            if(param1 is RoomObjectAvatarPostureUpdateMessage)
            {
               _loc7_ = param1 as RoomObjectAvatarPostureUpdateMessage;
               _loc9_.setString("figure_posture",_loc7_.postureType);
               return;
            }
            if(param1 is RoomObjectAvatarUpdateMessage)
            {
               _loc2_ = param1 as RoomObjectAvatarUpdateMessage;
               _loc9_.setNumber("head_direction",_loc2_.dirHead);
               return;
            }
            if(param1 is RoomObjectAvatarDirectionUpdateMessage)
            {
               _loc10_ = param1 as RoomObjectAvatarDirectionUpdateMessage;
               _loc9_.setNumber("head_direction",_loc10_.dirHead);
               return;
            }
            if(param1 is RoomObjectAvatarChatUpdateMessage)
            {
               _loc4_ = param1 as RoomObjectAvatarChatUpdateMessage;
               _loc9_.setNumber("figure_talk",1);
               _SafeStr_7213 = getTimer() + _loc4_.numberOfWords * 1000;
               return;
            }
            if(param1 is RoomObjectAvatarPetGestureUpdateMessage)
            {
               _loc13_ = param1 as RoomObjectAvatarPetGestureUpdateMessage;
               _loc9_.setString("figure_gesture",_loc13_.gesture);
               _SafeStr_7122 = getTimer() + 3000;
               return;
            }
            if(param1 is RoomObjectAvatarSleepUpdateMessage)
            {
               _loc8_ = param1 as RoomObjectAvatarSleepUpdateMessage;
               _loc9_.setNumber("figure_sleep",Number(_loc8_.isSleeping));
               return;
            }
         }
         if(param1 is RoomObjectAvatarSelectedMessage)
         {
            _loc3_ = param1 as RoomObjectAvatarSelectedMessage;
            _selected = _loc3_.selected;
            _SafeStr_5397 = null;
            return;
         }
         if(param1 is RoomObjectAvatarExperienceUpdateMessage)
         {
            _loc5_ = param1 as RoomObjectAvatarExperienceUpdateMessage;
            _loc9_.setNumber("figure_experience_timestamp",getTimer());
            _loc9_.setNumber("figure_gained_experience",_loc5_.gainedExperience);
            return;
         }
         if(param1 is RoomObjectAvatarFigureUpdateMessage)
         {
            _loc11_ = param1 as RoomObjectAvatarFigureUpdateMessage;
            _loc12_ = _loc9_.getString("figure");
            _loc6_ = new PetFigureData(_loc11_.figure);
            _loc9_.setString("figure",_loc11_.figure);
            _loc9_.setString("race",_loc11_.race);
            _loc9_.setNumber("pet_palette_index",_loc6_.paletteId);
            _loc9_.setNumber("pet_color",_loc6_.color);
            _loc9_.setNumber("pet_type",_loc6_.typeId);
            _loc9_.setNumberArray("pet_custom_layer_ids",_loc6_.customLayerIds);
            _loc9_.setNumberArray("pet_custom_part_ids",_loc6_.customPartIds);
            _loc9_.setNumberArray("pet_custom_palette_ids",_loc6_.customPaletteIds);
            _loc9_.setNumber("pet_is_riding",_loc11_.isRiding ? 1 : 0);
            return;
         }
      }
      
      override public function mouseEvent(param1:RoomSpriteMouseEvent, param2:IRoomGeometry) : void
      {
         var _loc5_:int = 0;
         var _loc8_:RoomObjectEvent = null;
         if(object == null || param1 == null)
         {
            return;
         }
         var _loc6_:IRoomObjectModelController = object.getModelController();
         var _loc7_:String = null;
         switch(param1.type)
         {
            case "click":
               _loc7_ = "ROE_MOUSE_CLICK";
               if(_debugMode)
               {
                  debugMouseEvent(param1);
               }
               break;
            case "mouseDown":
               if(!_debugMode)
               {
                  _loc5_ = int(_loc6_.getNumber("pet_type"));
                  if(_loc5_ == 16)
                  {
                     if(eventDispatcher != null)
                     {
                        _loc8_ = new RoomObjectMouseEvent("ROE_MOUSE_DOWN",object,param1.eventId,param1.altKey,param1.ctrlKey,param1.shiftKey,param1.buttonDown);
                        eventDispatcher.dispatchEvent(_loc8_);
                     }
                  }
               }
               break;
            case "doubleClick":
         }
         if(_loc7_ != null)
         {
            if(eventDispatcher != null)
            {
               _loc8_ = new RoomObjectMouseEvent(_loc7_,object,param1.eventId,param1.altKey,param1.ctrlKey,param1.shiftKey,param1.buttonDown);
               eventDispatcher.dispatchEvent(_loc8_);
            }
         }
      }
      
      private function debugMouseEvent(param1:RoomSpriteMouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:IRoomObjectModelController = object.getModelController();
         if(!param1.altKey && !param1.ctrlKey)
         {
            _loc3_ = int(_directions[_SafeStr_6754]);
            object.setDirection(new Vector3d(_loc3_));
            _loc2_.setNumber("head_direction",_loc3_ + _headDirectionDelta);
            _SafeStr_6754 = _SafeStr_6754 + 1;
            if(_SafeStr_6754 == _directions.length)
            {
               _SafeStr_6754 = 0;
            }
         }
         else if(param1.altKey && !param1.ctrlKey)
         {
            _SafeStr_8464 = _SafeStr_8464 + 1;
            _loc2_.setNumber("figure_posture",_SafeStr_8464);
            _loc2_.setNumber("figure_gesture",NaN);
         }
         else if(param1.ctrlKey && !param1.altKey)
         {
            _SafeStr_8542 = _SafeStr_8542 + 1;
            _loc2_.setNumber("figure_gesture",_SafeStr_8542);
         }
         else
         {
            _headDirectionDelta += 45;
            if(_headDirectionDelta > 45)
            {
               _headDirectionDelta = -45;
            }
            _loc3_ = int(object.getDirection().x);
            _loc2_.setNumber("head_direction",_loc3_ + _headDirectionDelta);
         }
      }
      
      override public function update(param1:int) : void
      {
         var _loc2_:IVector3d = null;
         var _loc3_:RoomObjectEvent = null;
         super.update(param1);
         if(_selected && object != null)
         {
            if(eventDispatcher != null)
            {
               _loc2_ = object.getLocation();
               if(_SafeStr_5397 == null || _SafeStr_5397.x != _loc2_.x || _SafeStr_5397.y != _loc2_.y || _SafeStr_5397.z != _loc2_.z)
               {
                  if(_SafeStr_5397 == null)
                  {
                     _SafeStr_5397 = new Vector3d();
                  }
                  _SafeStr_5397.assign(_loc2_);
                  _loc3_ = new RoomObjectMoveEvent("ROME_POSITION_CHANGED",object);
                  eventDispatcher.dispatchEvent(_loc3_);
               }
            }
         }
         if(object != null && object.getModelController() != null)
         {
            updateActions(param1,object.getModelController());
         }
      }
      
      private function updateActions(param1:int, param2:IRoomObjectModelController) : void
      {
         if(_SafeStr_7122 > 0 && param1 > _SafeStr_7122)
         {
            param2.setString("figure_gesture",null);
            _SafeStr_7122 = 0;
         }
         if(_SafeStr_7213 > 0)
         {
            if(param1 > _SafeStr_7213)
            {
               param2.setNumber("figure_talk",0);
               _SafeStr_7213 = 0;
            }
         }
         if(_SafeStr_8357 > 0 && param1 > _SafeStr_8357)
         {
            param2.setNumber("figure_expression",0);
            _SafeStr_8357 = 0;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1790 = "_-TJ"
 * @identifier _SafeStr_5397 = "_-qT"
 * @identifier _SafeStr_6754 = "_-s18"
 * @identifier _SafeStr_7122 = "_-8E"
 * @identifier _SafeStr_7213 = "_-m18"
 * @identifier _SafeStr_8357 = "_-F2Q"
 * @identifier _SafeStr_8464 = "_-218"
 * @identifier _SafeStr_8542 = "_-81Q"
 */
