package com.sulake.habbo.avatar.actions
{
   import com.sulake.core.assets._SafeCls_76;
   import flash.utils.Dictionary;
   
   public class AvatarActionManager
   {
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_4868:Dictionary;
      
      private var _defaultAction:ActionDefinition;
      
      private var _SafeStr_6342:ActionDefinition;
      
      public function AvatarActionManager(param1:_SafeCls_76, param2:XML)
      {
         super();
         _assets = param1;
         _SafeStr_4868 = new Dictionary();
         updateActions(param2);
      }
      
      public function updateActions(param1:XML) : void
      {
         var _loc4_:String = null;
         var _loc3_:ActionDefinition = null;
         for each(var _loc2_ in param1.action)
         {
            _loc4_ = String(_loc2_.@state);
            if(_loc4_ != "")
            {
               _loc3_ = new ActionDefinition(_loc2_);
               _SafeStr_4868[_loc4_] = _loc3_;
            }
         }
         parseActionOffsets();
      }
      
      private function parseActionOffsets() : void
      {
         var _loc9_:* = null;
         var _loc3_:String = null;
         var _loc7_:XML = null;
         var _loc6_:String = null;
         var _loc10_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         for each(_loc9_ in _SafeStr_4868)
         {
            _loc3_ = _loc9_.state;
            if(_assets.hasAsset("action_offset_" + _loc3_))
            {
               _loc7_ = _assets.getAssetByName("action_offset_" + _loc3_).content as XML;
               for each(var _loc2_ in _loc7_.offset)
               {
                  _loc6_ = String(_loc2_.@size);
                  _loc10_ = parseInt(_loc2_.@direction);
                  _loc1_ = parseInt(_loc2_.@x);
                  _loc5_ = parseInt(_loc2_.@y);
                  _loc4_ = Number(_loc2_.@z);
                  _loc9_.setOffsets(_loc6_,_loc10_,new Array(_loc1_,_loc5_,_loc4_));
               }
            }
         }
      }
      
      public function getActionDefinition(param1:String) : ActionDefinition
      {
         for each(var _loc2_ in _SafeStr_4868)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getActionDefinitionWithState(param1:String) : ActionDefinition
      {
         return _SafeStr_4868[param1];
      }
      
      public function getDefaultAction() : ActionDefinition
      {
         if(_defaultAction)
         {
            return _defaultAction;
         }
         for each(var _loc1_ in _SafeStr_4868)
         {
            if(_loc1_.isDefault)
            {
               _defaultAction = _loc1_;
               return _loc1_;
            }
         }
         return null;
      }
      
      public function getDefaultLayAction() : ActionDefinition
      {
         if(_SafeStr_6342)
         {
            return _SafeStr_6342;
         }
         _SafeStr_6342 = getDefaultAction().copy();
         _SafeStr_6342.setGeometryType("horizontal");
         _SafeStr_6342.setState("lay");
         _SafeStr_6342.setAssetPartDefinition("lay");
         return _SafeStr_6342;
      }
      
      public function getCanvasOffsets(param1:Array, param2:String, param3:int) : Array
      {
         var _loc4_:Array = null;
         var _loc5_:ActiveActionData = null;
         var _loc7_:ActionDefinition = null;
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = param1[_loc6_] as ActiveActionData;
            _loc7_ = _SafeStr_4868[_loc5_.actionType] as ActionDefinition;
            if(_loc7_ != null && _loc7_.getOffsets(param2,param3) != null)
            {
               _loc4_ = _loc7_.getOffsets(param2,param3);
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function sortActions(param1:Array) : Array
      {
         var _loc4_:ActionDefinition = null;
         param1 = filterActions(param1);
         var _loc2_:Array = [];
         for each(var _loc3_ in param1)
         {
            _loc4_ = _SafeStr_4868[_loc3_.actionType];
            if(_loc4_ != null)
            {
               _loc3_.definition = _loc4_;
               _loc2_.push(_loc3_);
            }
         }
         _loc2_.sort(orderByPrecedence);
         return _loc2_;
      }
      
      private function filterActions(param1:Array) : Array
      {
         var _loc3_:ActiveActionData = null;
         var _loc7_:ActionDefinition = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc2_:Array = [];
         var _loc6_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_] as ActiveActionData;
            _loc7_ = _SafeStr_4868[_loc3_.actionType] as ActionDefinition;
            if(_loc7_ != null)
            {
               _loc6_ = _loc6_.concat(_loc7_.getPrevents(_loc3_.actionParameter));
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_] as ActiveActionData;
            _loc5_ = _loc3_.actionType;
            if(_loc3_.actionType == "fx")
            {
               _loc5_ += "." + _loc3_.actionParameter;
            }
            if(_loc6_.indexOf(_loc5_) == -1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function orderByPrecedence(param1:_SafeCls_2769, param2:_SafeCls_2769) : Number
      {
         var _loc3_:Number = param1.definition.precedence;
         var _loc4_:Number = param2.definition.precedence;
         if(_loc3_ < _loc4_)
         {
            return 1;
         }
         if(_loc3_ > _loc4_)
         {
            return -1;
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_2769 = "_-2v"
 * @identifier _SafeStr_4868 = "_-A2l"
 * @identifier _SafeStr_6342 = "_-Mk"
 */
